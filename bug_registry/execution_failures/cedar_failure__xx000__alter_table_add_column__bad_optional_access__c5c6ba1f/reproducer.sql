-- Reproducer for cedar_failure__xx000__alter_table_add_column__bad_optional_access__c5c6ba1f
-- Signature: CEDAR_FAILURE|XX000|ALTER TABLE ADD COLUMN|bad optional access
-- Reduced from V20260804_152327__.sql: 72 -> 2 statements, 57 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY
);

ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
