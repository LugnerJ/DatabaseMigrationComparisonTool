-- Reproducer for cedar_failure__42883__create_table__unsupported_argument_types_bigint_unknow__c012c855
-- Signature: CEDAR_FAILURE|42883|CREATE TABLE|unsupported argument types (bigint, unknown) in call to to_char
-- Reduced from V20260711_154345__.sql: 127 -> 2 statements, 85 oracle runs
-- Postgres runs every statement cleanly

CREATE SEQUENCE project_code_seq
  START WITH 1
  INCREMENT BY 1
  MINVALUE 1
  CACHE 10;

CREATE TABLE projects (
    project_code text DEFAULT concat('PRJ-', to_char(nextval('project_code_seq'), 'FM000000'))
);
