-- Reproducer for state_mismatch__pg_attribute__value_diff__attname__651fd56f
-- Signature: STATE_MISMATCH|pg_attribute|VALUE_DIFF|attname
-- Reduced from V20261126_133032_2__.sql: 795 -> 2 statements, 45 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE employees ();

ALTER TABLE employees ADD COLUMN chief_stakeholder_engagement_management_planning_science_officer BOOLEAN;
