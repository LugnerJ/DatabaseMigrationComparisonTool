-- Reproducer for state_mismatch__infoschemacolumnudtusage__extra_rows__891446fe
-- Signature: STATE_MISMATCH|infoSchemaColumnUdtUsage|EXTRA_ROWS|
-- Reduced from V20261126_133032_2__.sql: 795 -> 3 statements, 71 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE employees ();

ALTER TABLE employees ADD COLUMN chief_stakeholder_engagement_management_planning_science_officer BOOLEAN;

ALTER TABLE employees ADD COLUMN chief_communication_management_planning_science_officer BOOLEAN;
