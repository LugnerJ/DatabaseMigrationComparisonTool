DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP USER IF EXISTS alice_admin;
DROP USER IF EXISTS bob_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_details(employee_id),
    priority_level INTEGER,
    project_budget INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_description VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    priority VARCHAR(10),
    category VARCHAR(50),
    task_label VARCHAR(50),
    supervisor_id INTEGER REFERENCES employee_details(employee_id),
    created_by VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;

CREATE USER alice_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO staff_role;
GRANT SELECT ON employee_details TO staff_role;
GRANT SELECT, UPDATE(is_completed, actual_hours) ON project_tasks TO staff_role;

GRANT manager_role TO alice_admin;
GRANT staff_role TO bob_user;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 200000.00);

INSERT INTO employee_details (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 90000, 'Active');
INSERT INTO employee_details (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 85000, 'Active');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, project_budget) VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 101, 1, 50000);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, actual_hours, priority, category, created_by) VALUES (1, 'Design Schema', 101, '2023-02-01', TRUE, 40, 35, 'High', 'Design', 'System');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, actual_hours, priority, category, created_by) VALUES (1, 'Write Migrations', 102, '2023-03-01', FALSE, 80, 20, 'Medium', 'Coding', 'System');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE department_id = 2;
UPDATE employee_details SET performance_rating = 5 WHERE employee_id = 101;
UPDATE employee_details SET performance_rating = 4 WHERE employee_id = 102;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;
UPDATE project_tasks SET impact_score = 10 WHERE task_id = 1;
UPDATE project_tasks SET impact_score = 8 WHERE task_id = 2;
UPDATE project_members SET security_clearance = 'Level 1' WHERE member_id = 1;
UPDATE departments SET contact_person = 'Manager A' WHERE department_id = 1;
UPDATE departments SET contact_person = 'Manager B' WHERE department_id = 2;
UPDATE employee_details SET emergency_contact = 'Spouse' WHERE employee_id = 101;
UPDATE employee_details SET emergency_contact = 'Parent' WHERE employee_id = 102;
UPDATE projects SET project_sponsor = 'VP Operations' WHERE project_id = 1;
UPDATE project_tasks SET qa_status = 'Passed' WHERE task_id = 1;
UPDATE project_tasks SET qa_status = 'Pending' WHERE task_id = 2;
UPDATE project_members SET is_active = TRUE WHERE member_id = 1;

ALTER TABLE departments ALTER COLUMN internal_code SET DATA TYPE VARCHAR(20);
ALTER TABLE employee_details ALTER COLUMN performance_rating SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN progress_percentage SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN impact_score SET DEFAULT 0;
ALTER TABLE project_members ALTER COLUMN security_clearance SET DEFAULT 'General';
ALTER TABLE departments ALTER COLUMN contact_person SET DATA TYPE VARCHAR(150);
ALTER TABLE employee_details ALTER COLUMN emergency_contact SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_sponsor SET DATA TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN qa_status SET DEFAULT 'New';
ALTER TABLE project_members ALTER COLUMN is_active SET DEFAULT TRUE;

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor VARCHAR(50)
);

CREATE TABLE system_settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value TEXT,
    description TEXT,
    is_editable BOOLEAN DEFAULT TRUE
);

INSERT INTO system_settings (setting_key, setting_value, description) VALUES ('max_connections', '100', 'Maximum allowed simultaneous users');
INSERT INTO system_settings (setting_key, setting_value, description) VALUES ('log_level', 'INFO', 'System logging level');

ALTER TABLE audit_logs ADD COLUMN change_summary TEXT;
ALTER TABLE system_settings ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN affected_row_id INTEGER;
ALTER TABLE system_settings ADD COLUMN environment VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN status_code INTEGER;
ALTER TABLE system_settings ADD COLUMN version_number INTEGER;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE system_settings ADD COLUMN is_required BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;
ALTER TABLE system_settings ADD COLUMN validation_regex TEXT;

UPDATE system_settings SET last_modified_by = 'admin' WHERE setting_key = 'max_connections';
UPDATE system_settings SET environment = 'production' WHERE setting_key = 'log_level';
UPDATE system_settings SET version_number = 1 WHERE setting_key = 'max_connections';
UPDATE system_settings SET is_required = TRUE WHERE setting_key = 'max_connections';
UPDATE system_settings SET validation_regex = '^[0-9]+$' WHERE setting_key = 'max_connections';
UPDATE system_settings SET last_modified_by = 'admin' WHERE setting_key = 'log_level';
UPDATE system_settings SET environment = 'production' WHERE setting_key = 'max_connections';
UPDATE system_settings SET version_number = 2 WHERE setting_key = 'log_level';
UPDATE system_settings SET is_required = FALSE WHERE setting_key = 'log_level';
UPDATE system_settings SET validation_regex = '^(INFO|DEBUG|ERROR)$' WHERE setting_key = 'log_level';