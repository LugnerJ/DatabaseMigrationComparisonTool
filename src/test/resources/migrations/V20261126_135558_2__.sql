DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_role;
DROP ROLE IF EXISTS new_app_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    assigned_employee_id INTEGER REFERENCES employee_details(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_description VARCHAR(200),
    assignment_date DATE
);

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    account_enabled BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE worker_role;
CREATE USER new_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO worker_role;
GRANT SELECT ON employee_details TO worker_role;
GRANT SELECT, UPDATE ON project_tasks TO worker_role;

GRANT manager_role TO new_app_user;

INSERT INTO departments (department_id, name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, office_location, budget) VALUES (2, 'Human Resources', 'Building B', 100000.00);
INSERT INTO departments (department_id, name, office_location, budget) VALUES (3, 'Marketing', 'Building C', 250000.00);

INSERT INTO employee_details (employee_id, department_id, first_name, last_name, email, hire_date, salary) VALUES (101, 1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000.00);
INSERT INTO employee_details (employee_id, department_id, first_name, last_name, email, hire_date, salary) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 92000.00);
INSERT INTO employee_details (employee_id, department_id, first_name, last_name, email, hire_date, salary) VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@company.com', '2019-11-05', 65000.00);

INSERT INTO projects (project_id, title, start_date, end_date, status, priority) VALUES (1, 'Cloud Migration', '2023-06-01', '2024-06-01', 'Active', 1);
INSERT INTO projects (project_id, title, start_date, end_date, status, priority) VALUES (2, 'Data Warehouse', '2023-07-01', '2024-01-01', 'Planning', 2);

INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, assigned_employee_id) VALUES (1, 1, 'Database Schema Design', 40, 101);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, assigned_employee_id) VALUES (2, 1, 'API Development', 120, 102);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assignment_date) VALUES (1, 1, 101, 'Lead Architect', '2023-06-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assignment_date) VALUES (2, 1, 102, 'Senior Developer', '2023-06-01');

INSERT INTO users_auth (username, password_hash) VALUES ('admin_user', 'hash_value_123');
INSERT INTO users_auth (username, password_hash) VALUES ('standard_user', 'hash_value_456');

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'Pending';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE department_id = 2;
UPDATE departments SET internal_code = 'MKT-01' WHERE department_id = 3;

UPDATE projects SET cost_center = 'CC-100' WHERE project_id = 1;
UPDATE projects SET cost_center = 'CC-200' WHERE project_id = 2;

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1;
UPDATE project_tasks SET status = 'To Do' WHERE task_id = 2;

UPDATE employee_details SET middle_name = 'Middle' WHERE employee_id = 101;
UPDATE employee_details SET middle_name = 'Ann' WHERE employee_id = 102;
UPDATE employee_details SET middle_name = 'Marie' WHERE employee_id = 103;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation VARCHAR(10),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE audit_log ADD COLUMN user_triggered VARCHAR(50);
ALTER TABLE audit_log ADD COLUMN ip_address VARCHAR(45);

INSERT INTO audit_log (table_name, operation, user_triggered) VALUES ('projects', 'INSERT', 'admin_user');
INSERT INTO audit_log (table_name, operation, user_triggered) VALUES ('employee_details', 'UPDATE', 'manager_user');

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE
);

INSERT INTO system_settings (setting_key, setting_value) VALUES ('max_connections', '100');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('timeout_seconds', '300');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('maintenance_mode', 'false');

ALTER TABLE system_settings ADD COLUMN description TEXT;
UPDATE system_settings SET description = 'Max DB connections' WHERE setting_key = 'max_connections';
UPDATE system_settings SET description = 'Query timeout limit' WHERE setting_key = 'timeout_seconds';
UPDATE system_settings SET description = 'System status flag' WHERE setting_key = 'maintenance_mode';