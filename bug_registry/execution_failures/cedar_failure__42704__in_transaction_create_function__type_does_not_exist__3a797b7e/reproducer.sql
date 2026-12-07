-- Reproducer for cedar_failure__42704__in_transaction_create_function__type_does_not_exist__3a797b7e
-- Signature: CEDAR_FAILURE|42704|IN TRANSACTION: CREATE FUNCTION|type "?" does not exist
-- Reduced from V20261117_151647__.sql: 55 -> 1 statements, 17 oracle runs
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE OR REPLACE FUNCTION update_timestamp() RETURNS TRIGGER AS $$ BEGIN NEW.last_login = CURRENT_TIMESTAMP; RETURN NEW; END; $$ LANGUAGE plpgsql;
