DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_data;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS department_groups;
DROP TABLE IF EXISTS company_units;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_units (
    unit_id INTEGER PRIMARY KEY,
    unit_name VARCHAR(255) NOT NULL,
    region_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_groups (
    group_id INTEGER PRIMARY KEY,
    unit_id INTEGER REFERENCES company_units(unit_id),
    group_name VARCHAR(255) NOT NULL,
    manager_id INTEGER,
    budget_limit NUMERIC(15, 2),
    fiscal_year INTEGER
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    group_id INTEGER REFERENCES department_groups(group_id),
    hire_date DATE,
    employee_status VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_data (
    task_id SERIAL PRIMARY KEY,
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(500),
    description TEXT,
    priority_level INTEGER DEFAULT 1,
    start_ts TIMESTAMP WITH TIME ZONE,
    end_ts TIMESTAMP WITH TIME ZONE,
    is_milestone BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES task_data(task_id),
    author_id INTEGER REFERENCES user_profiles(user_id),
    comment_text TEXT,
    comment_ts TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    task_id INTEGER REFERENCES task_data(task_id),
    allocated_resource_count INTEGER,
    compliance_required BOOLEAN DEFAULT FALSE,
    audit_trail_id UUID
);

GRANT SELECT, INSERT, UPDATE ON company_units TO service_app;
GRANT SELECT, INSERT, UPDATE ON department_groups TO service_app;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_data TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;

GRANT SELECT ON company_units TO report_viewer;
GRANT SELECT ON department_groups TO report_viewer;
GRANT SELECT ON user_profiles TO report_viewer;
GRANT SELECT ON task_data TO report_viewer;
GRANT SELECT ON task_comments TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;

INSERT INTO company_units (unit_id, unit_name, region_code) VALUES (1, 'Engineering', 'EMEA');
INSERT INTO company_units (unit_id, unit_name, region_code) VALUES (2, 'Marketing', 'APAC');
INSERT INTO company_units (unit_id, unit_name, region_code) VALUES (3, 'Sales', 'AMER');

INSERT INTO department_groups (group_id, unit_id, group_name, budget_limit, fiscal_year) VALUES (101, 1, 'Core Platform', 500000.00, 2024);
INSERT INTO department_groups (group_id, unit_id, group_name, budget_limit, fiscal_year) VALUES (102, 1, 'Cloud Services', 750000.00, 2024);
INSERT INTO department_groups (group_id, unit_id, group_name, budget_limit, fiscal_year) VALUES (201, 2, 'Global Branding', 300000.00, 2024);

INSERT INTO user_profiles (user_id, username, email, group_id, hire_date) VALUES (1, 'admin_user', 'admin@corp.internal', 101, '2023-01-15');
INSERT INTO user_profiles (user_id, username, email, group_id, hire_date) VALUES (2, 'dev_lead', 'lead@corp.internal', 101, '2023-02-20');
INSERT INTO user_profiles (user_id, username, email, group_id, hire_date) VALUES (3, 'mkt_specialist', 'mkt@corp.internal', 201, '2023-03-10');

INSERT INTO task_data (assigned_user_id, title, priority_level, estimated_hours) VALUES (1, 'Database Migration Initial Schema', 1, 40.5);
INSERT INTO task_data (assigned_user_id, title, priority_level, estimated_hours) VALUES (2, 'API Endpoint Refactoring', 2, 80.0);
INSERT INTO task_data (assigned_user_id, title, priority_level, estimated_hours) VALUES (3, 'Campaign Creative Review', 3, 15.0);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Initial migration looks solid.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Approved, proceeding to next phase.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Still pending dependency resolution.');

INSERT INTO project_assignments (project_name, task_id, allocated_resource_count, compliance_required) VALUES ('Omega Initiative', 1, 5, TRUE);
INSERT INTO project_assignments (project_name, task_id, allocated_resource_count, compliance_required) VALUES ('Alpha Strategy', 2, 3, FALSE);
INSERT INTO project_assignments (project_name, task_id, allocated_resource_count, compliance_required) VALUES ('Beta Launch', 3, 2, TRUE);

ALTER TABLE company_units ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE department_groups ADD COLUMN performance_metric NUMERIC(5, 2);
ALTER TABLE task_data ADD COLUMN severity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);

UPDATE company_units SET internal_code = 'UNIT-001' WHERE unit_id = 1;
UPDATE company_units SET internal_code = 'UNIT-002' WHERE unit_id = 2;
UPDATE company_units SET internal_code = 'UNIT-003' WHERE unit_id = 3;

UPDATE department_groups SET performance_metric = 95.5 WHERE group_id = 101;
UPDATE department_groups SET performance_metric = 88.2 WHERE group_id = 102;
UPDATE department_groups SET performance_metric = 91.0 WHERE group_id = 201;

UPDATE task_data SET severity_score = 10 WHERE task_id = 1;
UPDATE task_data SET severity_score = 5 WHERE task_id = 2;
UPDATE task_data SET severity_score = 2 WHERE task_id = 3;

UPDATE project_assignments SET project_lead_email = 'lead@corp.internal' WHERE assignment_id = 1;
UPDATE project_assignments SET project_lead_email = 'admin@corp.internal' WHERE assignment_id = 2;

-- Additional structure stabilization
ALTER TABLE user_profiles ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE task_data ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN comment_ts SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE company_units ALTER COLUMN unit_name SET NOT NULL;
ALTER TABLE department_groups ALTER COLUMN group_name SET NOT NULL;