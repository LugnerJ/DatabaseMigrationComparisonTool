-- Reproducer for cedar_failure__42p07__create_table__relation_already_exists__a8e85960
-- Signature: CEDAR_FAILURE|42P07|CREATE TABLE|relation "?" already exists
-- Reduced from V20260918_140829__.sql: 91 -> 3 statements, 78 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY
);

CREATE TABLE project_members (
    project_id INTEGER,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE project_tasks (
    project_id INTEGER,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id)
);
