-- Reproducer for state_mismatch__infoschemacolumns__extra_rows__d51748d8
-- Signature: STATE_MISMATCH|infoSchemaColumns|EXTRA_ROWS|
-- Reduced from V20261126_133032_2__.sql: 795 -> 2 statements, 50 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE employees ();

ALTER TABLE employees ADD COLUMN chief_stakeholder_engagement_management_planning_science_officer BOOLEAN;
