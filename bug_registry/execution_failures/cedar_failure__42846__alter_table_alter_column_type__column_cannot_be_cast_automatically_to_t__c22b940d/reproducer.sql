-- Reproducer for cedar_failure__42846__alter_table_alter_column_type__column_cannot_be_cast_automatically_to_t__c22b940d
-- Signature: CEDAR_FAILURE|42846|ALTER TABLE ALTER COLUMN TYPE|column "?" cannot be cast automatically to type varchar(?)
-- Reduced from V20261126_122357__.sql: 82 -> 2 statements, 48 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE tasks (
    priority INTEGER
);

ALTER TABLE tasks ALTER COLUMN priority TYPE VARCHAR(20);
