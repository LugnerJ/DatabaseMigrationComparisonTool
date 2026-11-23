-- Reproducer for state_mismatch__infoschemakeycolumnusage__missing_rows__c113e533
-- Signature: STATE_MISMATCH|infoSchemaKeyColumnUsage|MISSING_ROWS|
-- Reduced from V20260929_135701__.sql: 43 -> 2 statements, 37 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY
);

CREATE TABLE customer_profiles (
    customer_id BIGINT PRIMARY KEY REFERENCES customers(customer_id) ON DELETE CASCADE
);
