-- Reproducer for cedar_failure__42704__create_function__language_does_not_exist__cc9efabc
-- Signature: CEDAR_FAILURE|42704|CREATE FUNCTION|language "?" does not exist
-- Reduced from V20260929_134655__.sql: 40 -> 1 statements, 5 oracle runs
-- Postgres runs every statement cleanly

CREATE OR REPLACE FUNCTION drop_role_if_exists(role_name text) RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = role_name) THEN
        BEGIN
            EXECUTE format('REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM %I', role_name);
        EXCEPTION WHEN OTHERS THEN
        END;
        BEGIN
            EXECUTE format('REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM %I', role_name);
        EXCEPTION WHEN OTHERS THEN
        END;
        BEGIN
            EXECUTE format('REVOKE ALL PRIVILEGES ON SCHEMA public FROM %I', role_name);
        EXCEPTION WHEN OTHERS THEN
        END;
        BEGIN
            EXECUTE format('DROP USER %I', role_name);
        EXCEPTION WHEN OTHERS THEN
        END;
    END IF;
END;
$$ LANGUAGE plpgsql;
