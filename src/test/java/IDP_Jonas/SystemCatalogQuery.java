package IDP_Jonas;

import IDP_Jonas.state.StateDiff;
import lombok.Getter;

import java.util.List;

@Getter
public enum SystemCatalogQuery {

    PG_CLASS("pg_class", """
            SELECT n.nspname AS schema_name, c.relname, c.relkind, c.relnatts, c.relchecks, c.relreplident,
                   c.relhasindex, c.relrowsecurity, c.relisshared,
                   c.relpersistence, c.relhassubclass, c.relispopulated, c.relispartition,
                   c.relforcerowsecurity, c.reloptions::text AS reloptions,
                   (SELECT array_agg(acl::text ORDER BY acl::text) FROM unnest(c.relacl) AS acl)::text AS relacl
            FROM pg_class c
            JOIN pg_namespace n ON n.oid = c.relnamespace
            WHERE n.nspname NOT IN ('pg_catalog', 'information_schema', 'pg_toast')
            ORDER BY schema_name, c.relname;
            """, true, "schema_name", "relname"),

    PG_ROLES("pg_roles", """
            SELECT rolname, rolsuper, rolinherit, rolcreaterole, rolcreatedb, rolcanlogin, rolreplication,
                   rolbypassrls, rolconnlimit, rolconfig
            FROM pg_roles
            WHERE rolname NOT LIKE 'pg_%'
            ORDER BY rolname;
            """, true, "rolname"),

    // ACLs (here and in pg_class, pg_attribute, pg_proc, pg_type) are compared as sorted entries like
    // app_reader=U/postgres: Cedar writes the same entries, but sometimes in another order
    PG_NAMESPACE("pgNamespace", """
            SELECT nspname,
                   (SELECT array_agg(acl::text ORDER BY acl::text) FROM unnest(nspacl) AS acl)::text AS nspacl
            FROM pg_namespace
            ORDER BY nspname
            """, true, "nspname"),

    PG_AM("pg_am", """
            SELECT amname, amhandler, amtype
            FROM pg_am
            ORDER BY amname
            """, true, "amname"),

    PG_AUTHID("pg_Authid", """
            SELECT
                rolname,
                rolsuper,
                rolinherit,
                rolcreaterole,
                rolcreatedb,
                rolcanlogin,
                rolreplication,
                rolbypassrls,
                rolconnlimit,
                rolvaliduntil
            FROM
                pg_authid
            ORDER BY
                rolname ASC;
            """, true, "rolname"),

    PG_COLLATION("pg_Collation", """
                SELECT collname,
                collprovider,
                collisdeterministic,
                collencoding,
                collcollate,
                collctype,
                colliculocale,
                collicurules,
                collversion
            FROM pg_collation
            ORDER BY collprovider,
                collname;
            """, true, "collname", "collencoding"),

    PG_OPCLASS("pg_Opclass", """
            SELECT opcname,
                   opcdefault
            FROM pg_opclass
            ORDER BY
            opcdefault DESC,
                   opcname;
            """, true, "opcname"),

    // seqmax: Cedar's default maximum of a bigint sequence is 2^63-2, PostgreSQL's 2^63-1
    PG_SEQUENCE("pg_Sequence", """
            SELECT
                n.nspname AS schema_name,
                c.relname AS sequence_name,
                s.seqstart,
                s.seqincrement,
                s.seqmax,
                s.seqmin,
                s.seqcache,
                s.seqcycle
            FROM pg_sequence s
            JOIN pg_class c ON c.oid = s.seqrelid
            JOIN pg_namespace n ON n.oid = c.relnamespace
            ORDER BY n.nspname, c.relname;
            """, true, "schema_name", "sequence_name"),

    // comments with the object they belong to (kind, schema, name, column); objects of other catalogs only by their
    // catalog, user objects only (oid >= 16384, the first oid PostgreSQL gives to user objects)
    PG_DESCRIPTION("PgDescription", """
            SELECT 'relation' AS object_kind, n.nspname AS schema_name, c.relname AS object_name,
                   COALESCE(a.attname, '') AS column_name, d.description
            FROM pg_description d
            JOIN pg_class c ON d.classoid = 'pg_class'::regclass AND c.oid = d.objoid
            JOIN pg_namespace n ON n.oid = c.relnamespace
            LEFT JOIN pg_attribute a ON d.objsubid > 0 AND a.attrelid = c.oid AND a.attnum = d.objsubid
            WHERE n.nspname NOT IN ('pg_catalog', 'information_schema', 'pg_toast')
            UNION ALL
            SELECT 'function', n.nspname, p.proname, '', d.description
            FROM pg_description d
            JOIN pg_proc p ON d.classoid = 'pg_proc'::regclass AND p.oid = d.objoid
            JOIN pg_namespace n ON n.oid = p.pronamespace
            WHERE n.nspname NOT IN ('pg_catalog', 'information_schema', 'pg_toast')
            UNION ALL
            SELECT 'schema', n.nspname, n.nspname, '', d.description
            FROM pg_description d
            JOIN pg_namespace n ON d.classoid = 'pg_namespace'::regclass AND n.oid = d.objoid
            UNION ALL
            SELECT 'type', n.nspname, t.typname, '', d.description
            FROM pg_description d
            JOIN pg_type t ON d.classoid = 'pg_type'::regclass AND t.oid = d.objoid
            JOIN pg_namespace n ON n.oid = t.typnamespace
            WHERE n.nspname NOT IN ('pg_catalog', 'information_schema', 'pg_toast')
            UNION ALL
            SELECT 'constraint', n.nspname, co.conname, COALESCE(tc.relname, ''), d.description
            FROM pg_description d
            JOIN pg_constraint co ON d.classoid = 'pg_constraint'::regclass AND co.oid = d.objoid
            JOIN pg_namespace n ON n.oid = co.connamespace
            LEFT JOIN pg_class tc ON tc.oid = co.conrelid
            WHERE n.nspname NOT IN ('pg_catalog', 'information_schema', 'pg_toast')
            UNION ALL
            SELECT d.classoid::regclass::text, '', '', '', d.description
            FROM pg_description d
            WHERE d.objoid >= 16384
              AND d.classoid NOT IN ('pg_class'::regclass, 'pg_proc'::regclass, 'pg_namespace'::regclass,
                                     'pg_type'::regclass, 'pg_constraint'::regclass)
            """, true, "object_kind", "schema_name", "object_name", "column_name"),

    // comments on roles and databases
    PG_SHDESCRIPTION("PgShDescription", """
            SELECT 'role' AS object_kind, r.rolname AS object_name, s.description
            FROM pg_shdescription s
            JOIN pg_roles r ON s.classoid = 'pg_authid'::regclass AND r.oid = s.objoid
            UNION ALL
            SELECT 'database', db.datname, s.description
            FROM pg_shdescription s
            JOIN pg_database db ON s.classoid = 'pg_database'::regclass AND db.oid = s.objoid
            """, true, "object_kind", "object_name"),

    // role memberships (GRANT role TO user); applicable_roles and enabled_roles only show the roles of the current user
    PG_AUTH_MEMBERS("pgAuthMembers", """
            SELECT r.rolname AS role_name, m.rolname AS member_name, COALESCE(g.rolname, '') AS grantor_name,
                   am.admin_option, am.inherit_option, am.set_option
            FROM pg_auth_members am
            JOIN pg_roles r ON r.oid = am.roleid
            JOIN pg_roles m ON m.oid = am.member
            LEFT JOIN pg_roles g ON g.oid = am.grantor
            ORDER BY role_name, member_name
            """, true, "role_name", "member_name", "grantor_name"),

    // ALTER DEFAULT PRIVILEGES; the privileges as sorted entries like in relacl
    PG_DEFAULT_ACL("pgDefaultAcl", """
            SELECT r.rolname AS role_name, COALESCE(n.nspname, '') AS schema_name, d.defaclobjtype,
                   (SELECT array_agg(acl::text ORDER BY acl::text) FROM unnest(d.defaclacl) AS acl)::text AS defaclacl
            FROM pg_default_acl d
            JOIN pg_roles r ON r.oid = d.defaclrole
            LEFT JOIN pg_namespace n ON n.oid = d.defaclnamespace
            ORDER BY role_name, schema_name, d.defaclobjtype
            """, true, "role_name", "schema_name", "defaclobjtype"),

    // ALTER DATABASE ... SET and ALTER ROLE ... [IN DATABASE ...] SET
    PG_DB_ROLE_SETTING("pgDbRoleSetting", """
            SELECT COALESCE(d.datname, '') AS database_name, COALESCE(r.rolname, '') AS role_name,
                   s.setconfig::text AS setconfig
            FROM pg_db_role_setting s
            LEFT JOIN pg_database d ON d.oid = s.setdatabase
            LEFT JOIN pg_roles r ON r.oid = s.setrole
            ORDER BY database_name, role_name
            """, true, "database_name", "role_name"),

    // which tables and columns a view uses; the view definition itself is formatted differently by Cedar
    INFO_SCHEMA_VIEW_TABLE_USAGE("infoSchemaViewTableUsage", """
            SELECT view_schema, view_name, table_schema, table_name
            FROM information_schema.view_table_usage
            WHERE view_schema NOT IN ('pg_catalog', 'information_schema')
            """, true),

    INFO_SCHEMA_VIEW_COLUMN_USAGE("infoSchemaViewColumnUsage", """
            SELECT view_schema, view_name, table_schema, table_name, column_name
            FROM information_schema.view_column_usage
            WHERE view_schema NOT IN ('pg_catalog', 'information_schema')
            """, true),

    // the current value of every sequence: nextval in the migration (also through serial and identity columns)
    PG_SEQUENCES_STATE("pgSequencesState", """
            SELECT schemaname, sequencename, last_value
            FROM pg_sequences
            WHERE schemaname NOT IN ('pg_catalog', 'information_schema')
            ORDER BY schemaname, sequencename
            """, true, "schemaname", "sequencename"),

    // the CHECK expressions, normalized (see ExpressionNormalizer): Cedar adds no casts and fewer parentheses
    PG_CHECK_CONSTRAINTS("pgCheckConstraints", """
            SELECT n.nspname AS schema_name, COALESCE(tc.relname, '') AS table_name, c.conname,
                   pg_get_constraintdef(c.oid) AS check_definition
            FROM pg_constraint c
            JOIN pg_namespace n ON n.oid = c.connamespace
            LEFT JOIN pg_class tc ON tc.oid = c.conrelid
            WHERE c.contype = 'c'
              AND n.nspname NOT IN ('pg_catalog', 'information_schema', 'pg_toast')
            ORDER BY schema_name, table_name, c.conname
            """, true, "schema_name", "table_name", "conname"),

    INFO_SCHEMA("infoSchema", """
            SELECT * FROM information_schema.tables
            ORDER BY table_schema, table_type, table_name;
            """, true, "table_schema", "table_name"),

    INFO_SCHEMA_COLUMNS("infoSchemaColumns", """
            SELECT 
                table_catalog,
                table_schema,
                table_name,
                column_name,
                ordinal_position,
                is_nullable,
                data_type,
                character_maximum_length,
                numeric_precision,
                numeric_precision_radix,
                numeric_scale,
                datetime_precision,
                interval_type,
                interval_precision,
                character_set_catalog,
                character_set_schema,
                character_set_name,
                collation_catalog,
                collation_schema,
                collation_name,
                domain_catalog,
                domain_schema,
                domain_name,
                udt_catalog,
                udt_schema,
                udt_name,
                scope_catalog,
                scope_schema,
                scope_name,
                maximum_cardinality,
                dtd_identifier,
                is_self_referencing,
                is_identity,
                identity_generation,
                identity_start,
                identity_increment,
                identity_maximum,
                identity_minimum,
                identity_cycle,
                is_generated,
                generation_expression,
                is_updatable
            FROM information_schema.columns 
            WHERE table_schema = 'public' 
            ORDER BY table_name, ordinal_position;
            """, true, "table_schema", "table_name", "column_name"),


    INFO_SCHEMA_CATALOG_NAME("infoSchemaCatalogName", """
            SELECT * FROM information_schema.information_schema_catalog_name
            """, true),

    INFO_SCHEMA_ADMINISTRABLE_ROLE_AUTHORIZATIONS("infoSchemaAdministrableRoleAuthorizations", """
            SELECT * FROM information_schema.administrable_role_authorizations
            """, true, "grantee", "role_name"),

    INFO_SCHEMA_APPLICABLE_ROLES("infoSchemaApplicableRoles", """
            SELECT * FROM information_schema.applicable_roles
            ORDER BY role_name, grantee
            """, true, "grantee", "role_name"),

    INFO_SCHEMA_CHARACTER_SETS("infoSchemaCharacterSets", """
            SELECT * FROM information_schema.character_sets
            """, true, "character_set_name"),

    //different brackets that result in semantically equivalent result
    INFO_SCHEMA_CHECK_CONSTRAINTS("infoSchemaCheckConstraints", """
            SELECT check_clause, constraint_catalog, constraint_schema FROM information_schema.check_constraints
            ORDER BY check_clause, constraint_schema
            """, false),

    INFO_SCHEMA_COLLATIONS("infoSchemaCollations", """
            SELECT * FROM information_schema.collations
            """, true, "collation_schema", "collation_name"),

    INFO_SCHEMA_CHARACTER_SET_APPLICABILITY("infoSchemaCharacterSetApplicability", """
            SELECT * FROM information_schema.collation_character_set_applicability
            """, true, "collation_schema", "collation_name"),

    INFO_SCHEMA_COLUMN_UDT_USAGE("infoSchemaColumnUdtUsage", """
            SELECT * FROM information_schema.column_udt_usage
            ORDER BY column_name, table_name
            """, true, "table_schema", "table_name", "column_name"),
    INFO_SCHEMA_COLUMN_USAGE("infoSchemaConstraintColumnUsage", """
            SELECT * FROM information_schema.constraint_column_usage
            ORDER BY   constraint_name, table_name, table_schema, column_name
            """, true, "constraint_schema", "constraint_name", "table_name", "column_name"),
    INFO_SCHEMA_CONSTRAINS_TABLE_USAGE("infoSchemaConstraintTableUsage", """
            SELECT * FROM information_schema.constraint_table_usage
            ORDER BY constraint_name, table_name
            """, true, "constraint_schema", "constraint_name", "table_name"),
    //remove object_name because it has different id at the end
    INFO_SCHEMA_DATA_TYPE_PRIVILEGES("infoSchemaDataTypePrivileges", """
            SELECT object_catalog, object_schema, object_type, dtd_identifier
            FROM information_schema.data_type_privileges
            ORDER BY dtd_identifier, object_schema
            """, true),
    INFO_SCHEMA_ELEMENT_TYPES("InfoSchemaElementTypes", """
            SELECT object_catalog,
                   object_schema,
                   object_name,
                   object_type,
                   collection_type_identifier,
                   data_type,
                   character_maximum_length,
                   character_octet_length,
                   character_set_catalog,
                   character_set_schema,
                   character_set_name,
                   collation_catalog,
                   collation_schema,
                   collation_name,
                   numeric_precision,
                   numeric_precision_radix,
                   numeric_scale,
                   datetime_precision,
                   interval_type,
                   interval_precision,
                   udt_catalog,
                   udt_schema,
                   udt_name,
                   scope_catalog,
                   scope_schema,
                   scope_name,
                   maximum_cardinality,
                   dtd_identifier
            FROM information_schema.element_types
            ORDER BY dtd_identifier, object_name
            """, true, "object_schema", "object_name", "object_type", "collection_type_identifier"),
    INFO_SCHEMA_ENABLED_ROLES("infoSchemaEnabledRoles", """
            SELECT * FROM information_schema.enabled_roles
            ORDER BY role_name
            """, true, "role_name"),
    INFO_SCHEMA_KEY_COLUMN_USAGE("infoSchemaKeyColumnUsage", """
            SELECT\s
                constraint_catalog,\s
                constraint_schema,\s
                constraint_name,\s
                table_catalog,\s
                table_schema,\s
                table_name,\s
                column_name,\s
                ordinal_position,
                position_in_unique_constraint
            FROM information_schema.key_column_usage
            ORDER BY column_name, constraint_name;
            """, true, "constraint_schema", "constraint_name", "column_name"),
    INFO_SCHEMA_PARAMETERS("infoSchemaParameters", """
            SELECT
                   as_locator,
                   character_maximum_length,
                   character_octet_length,
                   character_set_catalog,
                   character_set_name,
                   character_set_schema,
                   collation_catalog,
                   collation_name,
                   collation_schema,
                   data_type,
                   datetime_precision,
                   dtd_identifier,
                   interval_precision,
                   interval_type,
                   is_result,
                   maximum_cardinality,
                   numeric_precision,
                   numeric_precision_radix,
                   numeric_scale,
                   ordinal_position,
                   parameter_default,
                   parameter_mode,
                   parameter_name,
                   scope_catalog,
                   scope_name,
                   scope_schema,
                   specific_catalog,
                   specific_schema,
                   udt_catalog,
                   udt_name,
                   udt_schema
               FROM information_schema.parameters;""", true),
    INFO_SCHEMA_REFERENTIAL_CONSTRAINTS("infoSchemaReferentialConstraints", """
            SELECT\s
                constraint_catalog,\s
                constraint_schema,\s
                constraint_name,\s
                unique_constraint_catalog,
                unique_constraint_schema,
                unique_constraint_name,
                match_option,\s
                update_rule,\s
                delete_rule
            FROM information_schema.referential_constraints
            ORDER BY constraint_name;
            """, true, "constraint_schema", "constraint_name"),
    INFO_SCHEMA_ROLE_USAGE_GRANTS("infoSchemaRoleUsageGrants", """
            SELECT\s
             grantor,
             grantee,\s
             object_catalog,\s
             object_schema,\s
             object_name,\s
             object_type,\s
             privilege_type,\s
             is_grantable
             FROM information_schema.role_usage_grants
             ORDER BY object_name, grantee;
            """, true, "grantee", "object_schema", "object_name", "object_type", "privilege_type"),
    // every column except specific_name, which contains the oid of the function
    INFO_SCHEMA_ROUTINES("infoSchemaRoutines", """
            SELECT specific_catalog,
                                          specific_schema,
                                          routine_catalog,
                                          routine_schema,
                                          routine_name,
                                          routine_type,
                                          module_catalog,
                                          module_schema,
                                          module_name,
                                          udt_catalog,
                                          udt_schema,
                                          udt_name,
                                          data_type,
                                          character_maximum_length,
                                          character_octet_length,
                                          collation_catalog,
                                          collation_schema,
                                          collation_name,
                                          character_set_catalog,
                                          character_set_schema,
                                          character_set_name,
                                          numeric_precision,
                                          numeric_precision_radix,
                                          numeric_scale,
                                          datetime_precision,
                                          interval_type,
                                          interval_precision,
                                          type_udt_catalog,
                                          type_udt_schema,
                                          type_udt_name,
                                          scope_catalog,
                                          scope_schema,
                                          scope_name,
                                          maximum_cardinality,
                                          dtd_identifier,
                                          routine_body,
                                          routine_definition,
                                          external_name,
                                          external_language,
                                          parameter_style,
                                          is_deterministic,
                                          sql_data_access,
                                          is_null_call,
                                          sql_path,
                                          schema_level_routine,
                                          max_dynamic_result_sets,
                                          is_user_defined_cast,
                                          is_implicitly_invocable,
                                          security_type,
                                          to_sql_specific_catalog,
                                          to_sql_specific_schema,
                                          to_sql_specific_name,
                                          created,
                                          last_altered,
                                          new_savepoint_level,
                                          is_udt_dependent,
                                          as_locator,
                                          result_cast_from_data_type,
                                          result_cast_as_locator,
                                          result_cast_char_max_length,
                                          result_cast_char_octet_length,
                                          result_cast_char_set_catalog,
                                          result_cast_char_set_schema,
                                          result_cast_char_set_name,
                                          result_cast_collation_catalog,
                                          result_cast_collation_schema,
                                          result_cast_collation_name,
                                          result_cast_numeric_precision,
                                          result_cast_numeric_precision_radix,
                                          result_cast_numeric_scale,
                                          result_cast_datetime_precision,
                                          result_cast_interval_type,
                                          result_cast_interval_precision,
                                          result_cast_type_udt_catalog,
                                          result_cast_type_udt_schema,
                                          result_cast_type_udt_name,
                                          result_cast_scope_catalog,
                                          result_cast_scope_schema,
                                          result_cast_scope_name,
                                          result_cast_maximum_cardinality,
                                          result_cast_dtd_identifier
                                      FROM information_schema.routines;""", true, "routine_schema", "routine_name"),
    INFO_SCHEMA_SCHEMATA("infoSchemaSchemata", """
            SELECT * FROM information_schema.schemata
            ORDER BY schema_name
            """, true, "schema_name"),
    INFO_SCHEMA_SEQUENCES("infoSchemaSequences", """
            SELECT\s
                sequence_catalog,\s
                sequence_schema,\s
                sequence_name,\s
                data_type,\s
                numeric_precision,
                numeric_precision_radix,\s
                numeric_scale,\s
                start_value,\s
                minimum_value,\s
                maximum_value,
                increment,\s
                cycle_option
            FROM information_schema.sequences
            ORDER BY sequence_name;
            """, true, "sequence_schema", "sequence_name"),

    INFO_SCHEMA_TABLE_CONSTRAINTS("infoSchemaTableConstraints", """
            SELECT\s
                constraint_catalog,\s
                constraint_schema,\s
                constraint_name,\s
                table_catalog,\s
                table_schema,\s
                table_name,\s
                constraint_type,\s
                is_deferrable,\s
                initially_deferred,
                enforced,
                nulls_distinct
            FROM information_schema.table_constraints
            -- PostgreSQL 16 lists every NOT NULL as a CHECK constraint named <schema oid>_<table oid>_<attnum>_not_null;
            -- the oids differ per database, NOT NULL itself is compared by infoSchemaColumns.is_nullable
            WHERE NOT (constraint_type = 'CHECK' AND constraint_name LIKE '%_not_null')
            ORDER BY constraint_name;
            """, true, "constraint_schema", "constraint_name"),
    // without view_definition: Cedar formats the query text differently
    INFO_SCHEMA_VIEWS("infoSchemaViews", """
            SELECT table_catalog, table_schema, table_name, check_option, is_updatable, is_insertable_into,
                   is_trigger_updatable, is_trigger_deletable, is_trigger_insertable_into
            FROM information_schema.views
            """, true, "table_schema", "table_name"),


    PG_GROUP("getPGGroup", """
            SELECT groname
            FROM pg_group
            ORDER BY groname
            """, true, "groname"),

    ROLES("getRoles", """
            SELECT 
                rolname,
                rolsuper,
                rolinherit,
                rolcreaterole,
                rolcreatedb,
                rolcanlogin,
                rolreplication,
                rolpassword,
                rolvaliduntil,
                rolbypassrls,
                rolconnlimit,
                rolconfig
            FROM 
                pg_roles
            ORDER BY 
                rolname ASC;
            """, true, "rolname"),
    // without definition: Cedar formats the query text very differently
    PG_VIEWS("getPGViews", """
            SELECT 
                schemaname,
                viewname,
                viewowner
            FROM 
                pg_views
            ORDER BY 
                schemaname ASC,
                viewname ASC;
            """, true, "schemaname", "viewname"),

    PG_SHADOW("getPgShadow", """
            SELECT 
                usename,
                usecreatedb,
                usesuper,
                userepl,
                usebypassrls,
                valuntil,
                useconfig
            FROM 
                pg_shadow
            ORDER BY 
                usename ASC; 
            """, true, "usename"),

    PG_TABLES("getPgTables", """
            SELECT 
                schemaname,
                tablename,
                tableowner,
                tablespace,
                hasindexes,
                hasrules,
                rowsecurity
            FROM 
                pg_tables
            ORDER BY 
                schemaname ASC,
                tablename ASC; 
            """, true, "schemaname", "tablename"),

    PG_TIMEZONE_ABBREVS("getPgTimezoneAbbrevs", """
            SELECT 
                abbrev,
                utc_offset,
                is_dst
            FROM 
                pg_timezone_abbrevs
            ORDER BY 
                abbrev ASC;
            """, true, "abbrev"),

    PG_TIMEZONE_NAMES("getPgTimezoneNames", """
            SELECT
                name,
                abbrev,
                utc_offset,
                is_dst
            FROM
                pg_timezone_names
            ORDER BY
                name ASC
            """, true, "name"),

    //no valuntil because infintty in null in cedar and something very large in pg
    PG_USER("getPgUser", """
            SELECT 
                usename,
                usecreatedb,
                usesuper,
                userepl,
                usebypassrls,
                useconfig
            FROM 
                pg_user
            ORDER BY 
                usename ASC;
            """, true, "usename"),

    // Every column that is not an id (attrelid, atttypid, attcollation are oids), except:
    // - attlen, attbyval, attalign, attstorage: physical storage of Cedar's own engine, differ for almost every column
    // - attoptions: Postgres stores an internal pg_attver=... entry for every column, Cedar has none
    // - atthasmissing, attmissingval: Postgres' "fast default" (ADD COLUMN ... DEFAULT stores the value for the old
    //   rows instead of rewriting the table), a storage optimization
    // atttypmod and attstattarget are null for dropped columns: Postgres keeps stale values in the placeholder row.
    // attname is null for index columns: Postgres does not rename an index column when its table column is renamed.
    // attnotnull: Cedar may guarantee NOT NULL where Postgres can't, see stricterInCedarFor.
    PG_ATTRIBUTE("pg_attribute", """
            SELECT\s
                     n.nspname,\s
                     c.relname,\s
                     CASE WHEN c.relkind IN ('i', 'I') THEN NULL ELSE a.attname END AS attname,
                     a.attnum,\s
                     a.attcacheoff,
                     CASE WHEN a.attisdropped THEN NULL ELSE a.atttypmod END AS atttypmod,
                     a.attndims,
                     a.attcompression,
                     a.attnotnull,
                     a.atthasdef,\s
                     a.attidentity,
                     a.attgenerated,
                     a.attisdropped,
                     a.attislocal,
                     a.attinhcount,
                     CASE WHEN a.attisdropped THEN NULL ELSE a.attstattarget END AS attstattarget,
                     (SELECT array_agg(acl::text ORDER BY acl::text) FROM unnest(a.attacl) AS acl)::text AS attacl,
                     a.attfdwoptions::text AS attfdwoptions
                 FROM pg_attribute a
                 JOIN pg_class c ON a.attrelid = c.oid
                 JOIN pg_namespace n ON c.relnamespace = n.oid
                 WHERE a.attnum > 0\s
                   AND n.nspname NOT IN ('pg_catalog', 'information_schema', 'pg_toast')
                 ORDER BY n.nspname, c.relname, a.attnum;
            """, true, "nspname", "relname", "attnum"),


    // do we actually support this since delta is always []
    PG_SETTINGS("getPgSettings", """
            SELECT 
                name,
                setting,
                unit,
                category,
                short_desc,
                extra_desc,
                context,
                vartype,
                source,
                min_val,
                max_val,
                enumvals,
                boot_val,
                reset_val,
                sourcefile,
                sourceline,
                pending_restart
            FROM 
                pg_settings
            ORDER BY 
                name ASC;
            """, false, "name"),

    // the DEFAULT expressions, normalized (see ExpressionNormalizer): Cedar formats them differently, e.g.
    // 'abc'::varchar instead of 'abc'::character varying, or pg_catalog.now() instead of now()
    PG_ATTR_DEF("getPgAttrDef", """
            SELECT n.nspname, c.relname, a.attname, pg_get_expr(d.adbin, d.adrelid) AS default_expression
            FROM pg_attrdef d
            JOIN pg_class c ON c.oid = d.adrelid
            JOIN pg_namespace n ON n.oid = c.relnamespace
            JOIN pg_attribute a ON a.attrelid = d.adrelid AND a.attnum = d.adnum
            WHERE n.nspname NOT IN ('pg_catalog', 'information_schema', 'pg_toast')
            ORDER BY n.nspname, c.relname, a.attname
            """, true, "nspname", "relname", "attname"),


    PG_INDEXES_ALL("getPGIndexes", """
            SELECT\s
                schemaname,\s
                tablename,\s
                indexname,\s
                tablespace,
                -- Cedar leaves out the schema of a table in public and doesn't quote keywords like "timestamp"
                replace(replace(indexdef, ' ON public.', ' ON '), '"', '') AS indexdef
            FROM pg_indexes
            ORDER BY indexname, tablename
            """, true, "schemaname", "indexname"),

    // without the planner estimates procost, prorows and proparallel and the internal node trees proargdefaults and
    // prosqlbody; the arguments are compared by information_schema.parameters
    PG_PROC("getPgProc", """
            SELECT
                n.nspname,
                p.proname,
                p.prokind,
                p.prosecdef,
                p.proleakproof,
                p.proisstrict,
                p.proretset,
                p.provolatile,
                p.pronargs,
                p.pronargdefaults,
                p.proargmodes::text AS proargmodes,
                p.proargnames::text AS proargnames,
                p.prosrc,
                p.probin,
                p.proconfig::text AS proconfig,
                (SELECT array_agg(acl::text ORDER BY acl::text) FROM unnest(p.proacl) AS acl)::text AS proacl
            FROM pg_proc p
            JOIN pg_namespace n ON n.oid = p.pronamespace
            WHERE n.nspname NOT IN ('pg_catalog', 'information_schema', 'pg_toast')
            ORDER BY n.nspname, p.proname, p.pronargs;
            """, true, "nspname", "proname", "pronargs"),


    // identified by index name; indkey are the column numbers; without indexprs and indpred (internal node trees)
    // and indcheckxmin (storage detail)
    PG_INDEX("pgIndex", """
            SELECT 
                n.nspname AS schema_name,
                ic.relname AS index_name,
                tc.relname AS table_name,
                i.indnatts,
                i.indnkeyatts,
                i.indisunique,
                i.indnullsnotdistinct,
                i.indisprimary,
                i.indisexclusion,
                i.indimmediate,
                i.indisclustered,
                i.indisvalid,
                i.indisready,
                i.indislive,
                i.indisreplident,
                i.indoption::text AS indoption,
                i.indkey::text AS indkey
            FROM pg_index i
            JOIN pg_class ic ON ic.oid = i.indexrelid
            JOIN pg_class tc ON tc.oid = i.indrelid
            JOIN pg_namespace n ON n.oid = ic.relnamespace
            -- pg_toast: PostgreSQL's internal indexes of TOAST tables (out-of-line storage), Cedar has none
            WHERE n.nspname NOT IN ('pg_toast', 'pg_catalog', 'information_schema')
            ORDER BY n.nspname, ic.relname;
            """, true, "schema_name", "index_name"),


    // CREATE / ALTER / DROP DATABASE; without encoding and collation (a new database copies them from its template,
    // which differ between the images) and with the privileges as sorted entries
    PG_DATABASE("PgDatabase", """
            SELECT d.datname,
                   r.rolname AS owner_name,
                   d.datistemplate,
                   d.datallowconn,
                   d.datconnlimit,
                   (SELECT array_agg(acl::text ORDER BY acl::text) FROM unnest(d.datacl) AS acl)::text AS datacl
            FROM pg_database d
            LEFT JOIN pg_roles r ON r.oid = d.datdba
            ORDER BY d.datname
            """, true, "datname"),

    // Without the array types (PostgreSQL creates one for every table and view, Cedar doesn't) and the row types of
    // views (PostgreSQL only); without the physical storage typlen, typbyval, typalign, typstorage and the internal
    // node tree typdefaultbin. typacl is null for the row type of a table: Cedar copies the table's privileges to it.
    PG_TYPE("PgType", """
            SELECT
                n.nspname,
                t.typname,
                t.typtype,
                t.typcategory,
                t.typispreferred,
                t.typisdefined,
                t.typdelim,
                t.typnotnull,
                t.typtypmod,
                t.typndims,
                t.typdefault,
                CASE WHEN t.typtype = 'c' AND c.relkind IN ('r', 'p') THEN NULL
                     ELSE (SELECT array_agg(acl::text ORDER BY acl::text) FROM unnest(t.typacl) AS acl)::text END AS typacl
            FROM pg_type t
            JOIN pg_namespace n ON n.oid = t.typnamespace
            LEFT JOIN pg_class c ON c.oid = t.typrelid
            WHERE n.nspname NOT IN ('pg_catalog', 'information_schema', 'pg_toast')
              AND t.typcategory <> 'A'
              AND (t.typtype <> 'c' OR c.relkind IN ('r', 'p', 'c'))
            ORDER BY n.nspname, t.typname;
            """, true, "nspname", "typname"),
    PG_ENUM("pgEnum", """
            SELECT n.nspname, t.typname, e.enumlabel, e.enumsortorder
            FROM pg_enum e
            JOIN pg_type t ON t.oid = e.enumtypid
            JOIN pg_namespace n ON n.oid = t.typnamespace
            ORDER BY n.nspname, t.typname, e.enumsortorder;
            """, true, "nspname", "typname", "enumlabel"),

    // without conbin (internal node tree) and connoinherit (Cedar has no table inheritance and reports every CHECK as
    // NO INHERIT); conkey/confkey are column numbers
    PG_CONSTRAINT("pg_constraint", """
            SELECT n.nspname AS schema_name, c.conname, c.contype,
                   COALESCE(tbl.relname, '') AS table_name,
                   c.condeferrable, c.condeferred, c.convalidated,
                   c.confupdtype, c.confdeltype, c.confmatchtype,
                   c.conislocal, c.coninhcount,
                   c.conkey::text AS conkey, c.confkey::text AS confkey, c.confdelsetcols::text AS confdelsetcols
            FROM pg_constraint c
            JOIN pg_namespace n ON c.connamespace = n.oid
            LEFT JOIN pg_class tbl ON c.conrelid = tbl.oid
            WHERE n.nspname NOT IN ('pg_catalog', 'information_schema', 'pg_toast')
            ORDER BY schema_name, c.conname;
            """, true, "schema_name", "conname", "table_name"),


    //additional verifications, keep those disabled, are still used
    STABILITY_INVALID_INDEXES("stabilityInvalidIndexes", """
            SELECT c.relname AS index_name 
            FROM pg_index i 
            JOIN pg_class c ON i.indexrelid = c.oid 
            WHERE i.indisvalid = false
            """, true),

    STABILITY_PUBLIC_VIEWS("stabilityPublicViews", """
            SELECT table_name 
            FROM information_schema.views 
            WHERE table_schema = 'public'
            """, true),

    STABILITY_HANGING_TRANSACTIONS("stabilityHangingTransactions", """
            SELECT query 
            FROM pg_stat_activity 
            WHERE state = 'idle in transaction' 
              AND pid <> pg_backend_pid()
            """, true);



    private final String key;
    private final String sql;
    private final boolean enabled;
    /**
     * Columns that identify a row (like a primary key). Used to pair a Postgres row with a Cedar row so that the
     * diff reports a value difference instead of one missing and one extra row. Empty if the rows have no identity.
     */
    private final List<String> keyColumns;

    SystemCatalogQuery(String key, String sql, boolean enabled, String... keyColumns) {
        this.key = key;
        this.sql = sql;
        this.enabled = enabled;
        this.keyColumns = List.of(keyColumns);
    }

    /** Key columns of a catalog query or of a part of the {@link IDP_Jonas.state.DataSnapshot}. */
    public static List<String> keyColumnsFor(String key) {
        for (SystemCatalogQuery query : values()) {
            if (query.key.equals(key)) {
                return query.keyColumns;
            }
        }
        return IDP_Jonas.state.DataSnapshot.keyColumnsFor(key);
    }

    /**
     * Columns holding an SQL expression that both databases format differently; they are compared after
     * {@link IDP_Jonas.state.ExpressionNormalizer#normalize}.
     */
    public List<String> normalizedColumns() {
        return switch (this) {
            case PG_ATTR_DEF -> List.of("default_expression");
            case PG_CHECK_CONSTRAINTS -> List.of("check_definition");
            default -> List.of();
        };
    }

    /**
     * Columns in which a stricter Cedar value is no bug: Cedar can sometimes guarantee NOT NULL where Postgres can't
     * (e.g. {@code CREATE TABLE ... AS SELECT}). Cedar NOT NULL where Postgres is nullable is accepted, a column that is
     * NOT NULL in Postgres but nullable in Cedar is still a difference. Covers every enabled query with nullability:
     * {@code pg_attribute.attnotnull} and {@code information_schema.columns.is_nullable}, which is derived from it.
     */
    public static List<StateDiff.StricterInCedar> stricterInCedarFor(String key) {
        if (PG_ATTRIBUTE.key.equals(key)) {
            return List.of(new StateDiff.StricterInCedar("attnotnull", "false", "true"));
        }
        if (INFO_SCHEMA_COLUMNS.key.equals(key)) {
            return List.of(new StateDiff.StricterInCedar("is_nullable", "YES", "NO"));
        }
        return IDP_Jonas.state.DataSnapshot.stricterInCedarFor(key);
    }

}
