-- Reproducer for cedar_failure__42704__create_function__type_does_not_exist__0f81d8d5
-- Signature: CEDAR_FAILURE|42704|CREATE FUNCTION|type "?" does not exist
-- Reduced from V20261117_145214__.sql: 67 -> 1 statements, 14 oracle runs
-- Postgres runs every statement cleanly

CREATE OR REPLACE FUNCTION update_timestamp() RETURNS TRIGGER AS $$ BEGIN NEW.created_at = CURRENT_TIMESTAMP; RETURN NEW; END; $$ LANGUAGE plpgsql;
