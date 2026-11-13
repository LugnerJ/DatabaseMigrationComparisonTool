package IDP_Jonas;

import lombok.Getter;

import java.util.List;

@Getter
public enum SystemCatalogQuery {

    PG_CLASS("pg_class", """
            SELECT n.nspname AS schema_name, c.relname, c.relkind, c.relnatts, c.relchecks, c.relreplident,
                   c.relhasindex, c.relrowsecurity, c.relisshared,
                   c.relpersistence, c.relhassubclass, c.relispopulated, c.relispartition
            FROM pg_class c
            JOIN pg_namespace n ON n.oid = c.relnamespace
            WHERE n.nspname NOT IN ('pg_catalog', 'information_schema', 'pg_toast')
            ORDER BY schema_name, c.relname;
            """, true, "schema_name", "relname"),

    PG_ROLES("pg_roles", """
            SELECT rolname, rolsuper, rolinherit, rolcreaterole, rolcreatedb, rolcanlogin, rolreplication,
                   rolbypassrls, rolconfig
            FROM pg_roles
            WHERE rolname NOT LIKE 'pg_%'
            ORDER BY rolname;
            """, true, "rolname"),

    PG_NAMESPACE("pgNamespace", """
            SELECT nspname,
                   (
                       SELECT array_agg(split_part(acl::text, '/', 1) ORDER BY split_part(acl::text, '/', 1))::text
                       FROM unnest(nspacl) AS acl
                   ) AS nspacl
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

    PG_SEQUENCE("pg_Sequence", """
            SELECT 
                seqstart,
                seqincrement,
                seqmin,
                seqcycle
            FROM 
                pg_sequence
            ORDER BY 
                seqcycle DESC,
                seqincrement,
                seqstart;
            """, true),

    PG_DESCRIPTION("PgDescription", """
            SELECT objsubid, description
            FROM pg_description
            ORDER BY description
            """, true),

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
                character_maximum_length,
                numeric_precision_radix,
                numeric_scale,
                datetime_precision,
                interval_type,
                interval_precision,
                character_set_catalog,
                character_set_schema,
                character_set_name,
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
            SELECT * FROM information_schema.administrable_role_authorizations
            """, true, "grantee", "role_name"),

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
            """, false, "constraint_schema", "constraint_name", "table_name"),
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
                   numeric_precision_radix,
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
    //ok if position_in_unique_constraint is always null?
    INFO_SCHEMA_KEY_COLUMN_USAGE("infoSchemaKeyColumnUsage", """
            SELECT\s
                constraint_catalog,\s
                constraint_schema,\s
                constraint_name,\s
                table_catalog,\s
                table_schema,\s
                table_name,\s
                column_name,\s
                ordinal_position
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
                match_option,\s
                update_rule,\s
                delete_rule
            FROM information_schema.referential_constraints
            ORDER BY constraint_name;
            """, true, "constraint_schema", "constraint_name"),
    INFO_SCHEMA_ROLE_USAGE_GRANTS("infoSchemaRoleUsageGrants", """
            SELECT\s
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
                                          numeric_precision_radix,
                                          numeric_scale,
                                          datetime_precision,
                                          interval_type,
                                          interval_precision,
                                          type_udt_catalog,
                                          type_udt_schema,
                                          type_udt_name,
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
                                          created,
                                          last_altered,
                                          new_savepoint_level,
                                          is_udt_dependent,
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
                                          result_cast_type_udt_name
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
                numeric_precision_radix,\s
                numeric_scale,\s
                start_value,\s
                minimum_value,\s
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
                initially_deferred
            FROM information_schema.table_constraints
            ORDER BY constraint_name;
            """, false, "constraint_schema", "constraint_name"),
    INFO_SCHEMA_VIEWS("infoSchemaViews", """
            SELECT * FROM information_schema.views
            """, false, "table_schema", "table_name"),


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
                rolconfig
            FROM 
                pg_roles
            ORDER BY 
                rolname ASC;
            """, true, "rolname"),
// disabled due to way different formatting in cedar compared to postgres
    PG_VIEWS("getPGViews", """
            SELECT 
                schemaname,
                viewname,
                viewowner,
                definition
            FROM 
                pg_views
            ORDER BY 
                schemaname ASC,
                viewname ASC;
            """, false, "schemaname", "viewname"),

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

    // no  a.attnotnull because sometimes cedar can guarantee that a value is not null but postgres does not => mismatch
    // removes datatype since timestamps and numerics are different (inf precision in pg but not cedar)
    // can not include attname because the attname of the index does not get updated in postgres if you rename a column
    PG_ATTRIBUTE("pg_attribute", """
            SELECT\s
                     n.nspname,\s
                     c.relname,\s
                     a.attnum,\s
                     a.attnotnull,
                     a.atthasdef,\s
                     a.attidentity,
                     a.attgenerated,
                     a.attisdropped
                 FROM pg_attribute a
                 JOIN pg_class c ON a.attrelid = c.oid
                 JOIN pg_namespace n ON c.relnamespace = n.oid
                 LEFT JOIN pg_attrdef ad ON a.attrelid = ad.adrelid AND a.attnum = ad.adnum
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

    // not possible to compare due to formatting
    PG_ATTR_DEF("getPgAttrDef", """
            SELECT adrelid, adnum, adbin
            FROM pg_attrdef
            ORDER BY adrelid
            """, false),


    // can not include indexdef because it has public. in front
    PG_INDEXES_ALL("getPGIndexes", """
            SELECT\s
                schemaname,\s
                tablename,\s
                indexname,\s
                tablespace\s
            FROM pg_indexes
            ORDER BY indexname, tablename
            """, true, "schemaname", "indexname"),

    //not possible due to formatting issues
    PG_PROC("getPgProc", """
            SELECT 
                proname,
                procost,
                prorows,
                prokind,
                prosecdef,
                proleakproof,
                proisstrict,
                proretset,
                provolatile,
                proparallel,
                pronargs,
                pronargdefaults,
                proargmodes,
                proargnames,
                proargdefaults,
                prosrc,
                probin,
                prosqlbody,
                proconfig,
                proacl
            FROM 
                pg_proc
            ORDER BY 
                prokind,
                provolatile,
                proname;
            """, false, "proname", "pronargs"),


    PG_INDEX("pgIndex", """
            SELECT 
                indnatts,
                indnkeyatts,
                indisunique,
                indnullsnotdistinct,
                indisprimary,
                indisexclusion,
                indimmediate,
                indisclustered,
                indisvalid,
                indcheckxmin,
                indisready,
                indislive,
                indisreplident,
                indoption,
                indexprs,
                indpred
            FROM 
                pg_index
            ORDER BY 
                indisprimary DESC,
                indisunique DESC,
                indisvalid DESC;
            """, false),


    //postgres always generates new entries here
    PG_DATABASE("PgDatabase", """
                SELECT datname,
                encoding,
                datlocprovider,
                datistemplate,
                datallowconn,
                datconnlimit,
                datcollate,
                datctype,
                daticulocale,
                daticurules,
                datcollversion,
                datacl
            FROM 
                pg_database
            ORDER BY 
                datistemplate DESC, 
                datname;
            """, false, "datname"),

    // here cedar creates way more entries than postgres
    PG_TYPE("PgType", """
            SELECT 
                typname,
                typlen,
                typbyval,
                typtype,
                typcategory,
                typispreferred,
                typisdefined,
                typdelim,
                typalign,
                typstorage,
                typnotnull,
                typtypmod,
                typndims,
                typdefaultbin,
                typdefault,
                typacl
            FROM 
                pg_type
            ORDER BY 
                typtype,
                typcategory,
                typname;
            """, false, "typname"),

    PG_CONSTRAINT("pg_constraint", """
            SELECT n.nspname AS schema_name, c.conname, c.contype,
                   COALESCE(tbl.relname, '') AS table_name,
                   c.condeferrable, c.condeferred, c.convalidated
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

    public static List<String> keyColumnsFor(String key) {
        for (SystemCatalogQuery query : values()) {
            if (query.key.equals(key)) {
                return query.keyColumns;
            }
        }
        return List.of();
    }

}
