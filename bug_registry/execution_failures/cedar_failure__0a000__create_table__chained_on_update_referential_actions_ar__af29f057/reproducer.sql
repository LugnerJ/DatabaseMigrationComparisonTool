-- Reproducer for cedar_failure__0a000__create_table__chained_on_update_referential_actions_ar__af29f057
-- Signature: CEDAR_FAILURE|0A000|CREATE TABLE|chained ON UPDATE referential actions are not supported: the referenced column is itself updated by another ON UPDATE CASCADE/SET NULL/SET DEFAULT constraint
-- Reduced from V20260701_104252__.sql: 18 -> 4 statements, 133 oracle runs
-- Postgres runs every statement cleanly

CREATE SCHEMA corporate;

CREATE TABLE corporate.projects (
    id bigserial PRIMARY KEY
);

CREATE TABLE corporate.employee_projects (
    employee_id bigint,
    project_id bigint,
    PRIMARY KEY (employee_id, project_id),
    FOREIGN KEY (project_id) REFERENCES corporate.projects(id) ON UPDATE CASCADE
);

CREATE TABLE corporate.timesheets (
    employee_id bigint,
    project_id bigint,
    FOREIGN KEY (employee_id, project_id) REFERENCES corporate.employee_projects(employee_id, project_id) ON UPDATE CASCADE
);
