-- Reproducer for cedar_failure__2bp01__alter_table_rename_column__cannot_rename_column_because_other_objec__ef5bff78
-- Signature: CEDAR_FAILURE|2BP01|ALTER TABLE RENAME COLUMN|cannot rename column "?" because other objects depend on it
-- Reduced from V20261126_115618__.sql: 64 -> 4 statements, 91 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE employees (
    dept_id INTEGER
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);

CREATE VIEW engineering_staff AS SELECT * FROM employees WHERE dept_id = 1;

ALTER TABLE employees RENAME COLUMN middle_name TO middle_initial;
