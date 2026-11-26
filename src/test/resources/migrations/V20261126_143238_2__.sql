DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_audit_log;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS migration_user;
CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    last_updated TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employee_details(emp_id),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    deadline TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description TEXT,
    allocated_percentage NUMERIC(5, 2)
);
CREATE TABLE users_audit_log (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100),
    action_performed TEXT,
    target_table VARCHAR(50),
    timestamp_executed TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);
CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value TEXT,
    description TEXT,
    category VARCHAR(50),
    is_enabled BOOLEAN
);
GRANT SELECT, INSERT, UPDATE ON departments TO migration_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO migration_user;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO migration_user;
GRANT SELECT, INSERT ON users_audit_log TO migration_user;
GRANT SELECT ON system_settings TO migration_user;
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'Human Resources', 'Building C', 150000.00);
INSERT INTO employee_details (emp_id, full_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'Alice Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Lead Engineer');
INSERT INTO employee_details (emp_id, full_name, email, dept_id, hire_date, salary, job_title) VALUES (102, 'Bob Jones', 'bob@company.com', 1, '2021-03-22', 85000, 'Senior Developer');
INSERT INTO employee_details (emp_id, full_name, email, dept_id, hire_date, salary, job_title) VALUES (103, 'Charlie Brown', 'charlie@company.com', 2, '2019-06-10', 75000, 'Marketing Specialist');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, status) VALUES (1, 'Alpha Migration', '2023-01-01', '2023-12-31', 1, 101, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, status) VALUES (2, 'Beta Launch', '2023-06-01', '2024-06-01', 2, 102, 'Planning');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, deadline, estimated_hours) VALUES (1, 1, 'Database schema design', 101, '2023-05-01 17:00:00', 40);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, deadline, estimated_hours) VALUES (2, 1, 'API documentation', 102, '2023-06-01 17:00:00', 20);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, deadline, estimated_hours) VALUES (3, 2, 'Market analysis report', 103, '2023-09-01 17:00:00', 60);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocated_percentage) VALUES (1, 1, 101, 'Project Manager', 100.00);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocated_percentage) VALUES (2, 1, 102, 'Lead Developer', 80.00);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocated_percentage) VALUES (3, 2, 103, 'Marketing Lead', 50.00);
INSERT INTO system_settings (setting_key, setting_value, description, category, is_enabled) VALUES ('MAINTENANCE_MODE', 'FALSE', 'Disable all write operations', 'GLOBAL', TRUE);
INSERT INTO system_settings (setting_key, setting_value, description, category, is_enabled) VALUES ('LOG_LEVEL', 'INFO', 'Detail level for system logs', 'LOGGING', TRUE);
INSERT INTO system_settings (setting_key, setting_value, description, category, is_enabled) VALUES ('TIMEOUT_LIMIT', '300', 'Maximum session duration in seconds', 'SECURITY', TRUE);
INSERT INTO users_audit_log (actor_name, action_performed, target_table, ip_address) VALUES ('system_admin', 'INITIAL_MIGRATION', 'all_tables', '127.0.0.1');
INSERT INTO users_audit_log (actor_name, action_performed, target_table, ip_address) VALUES ('system_admin', 'INSERT_DEPARTMENTS', 'departments', '127.0.0.1');
INSERT INTO users_audit_log (actor_name, action_performed, target_table, ip_address) VALUES ('system_admin', 'INSERT_EMPLOYEES', 'employee_details', '127.0.0.1');
INSERT INTO users_audit_log (actor_name, action_performed, target_table, ip_address) VALUES ('system_admin', 'INSERT_PROJECTS', 'projects', '127.0.0.1');
INSERT INTO users_audit_log (actor_name, action_performed, target_table, ip_address) VALUES ('system_admin', 'INSERT_TASKS', 'project_tasks', '127.0.0.1');
INSERT INTO users_audit_log (actor_name, action_performed, target_table, ip_address) VALUES ('system_admin', 'INSERT_ASSIGNMENTS', 'project_assignments', '127.0.0.1');
INSERT INTO users_audit_log (actor_name, action_performed, target_table, ip_address) VALUES ('system_admin', 'INSERT_SETTINGS', 'system_settings', '127.0.0.1');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20) DEFAULT 'N/A';
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20) DEFAULT '000-000-0000';
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255) DEFAULT 'None';
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50) DEFAULT 'v1.0';
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE users_audit_log ADD COLUMN severity_level VARCHAR(20) DEFAULT 'INFO';
ALTER TABLE system_settings ADD COLUMN last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 3;
UPDATE employee_details SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employee_details SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employee_details SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE projects SET version_tag = 'v1.1' WHERE project_id = 1;
UPDATE projects SET version_tag = 'v1.0' WHERE project_id = 2;
UPDATE project_tasks SET priority_score = 10 WHERE task_id = 1;
UPDATE project_tasks SET priority_score = 5 WHERE task_id = 2;
UPDATE project_tasks SET priority_score = 8 WHERE task_id = 3;
UPDATE users_audit_log SET severity_level = 'CRITICAL' WHERE log_id = 1;
UPDATE system_settings SET last_modified = CURRENT_TIMESTAMP WHERE setting_key = 'MAINTENANCE_MODE';
UPDATE system_settings SET last_modified = CURRENT_TIMESTAMP WHERE setting_key = 'LOG_LEVEL';
UPDATE system_settings SET last_modified = CURRENT_TIMESTAMP WHERE setting_key = 'TIMEOUT_LIMIT';
SELECT count(*) FROM departments;
SELECT count(*) FROM employee_details;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM users_audit_log;
SELECT count(*) FROM system_settings;
SELECT dept_name, office_location FROM departments WHERE budget > 200000;
SELECT full_name, salary FROM employee_details WHERE is_active = TRUE ORDER BY salary DESC;
SELECT project_name, status FROM projects WHERE priority_level = 1;
SELECT task_description FROM project_tasks WHERE estimated_hours > 30;
SELECT role_description FROM project_assignments WHERE allocated_percentage > 75;
SELECT actor_name, action_performed FROM users_audit_log ORDER BY timestamp_executed DESC;
SELECT setting_key, setting_value FROM system_settings WHERE is_enabled = TRUE;
SELECT d.dept_name, e.full_name FROM departments d JOIN employee_details e ON d.dept_id = e.dept_id;
SELECT p.project_name, e.full_name AS manager_name FROM projects p JOIN employee_details e ON p.manager_id = e.emp_id;
SELECT t.task_description, p.project_name FROM project_tasks t JOIN projects p ON t.project_id = p.project_id;
SELECT e.full_name, a.role_description FROM employee_details e JOIN project_assignments a ON e.emp_id = a.emp_id;
SELECT count(*) FROM employee_details WHERE dept_id = 1;
SELECT count(*) FROM employee_details WHERE dept_id = 2;
SELECT count(*) FROM employee_details WHERE dept_id = 3;
SELECT avg(salary) FROM employee_details;
SELECT max(salary) FROM employee_details;
SELECT min(salary) FROM employee_details;
SELECT sum(budget) FROM departments;
SELECT avg(estimated_hours) FROM project_tasks;
SELECT sum(allocated_percentage) FROM project_assignments;
SELECT current_user;
SELECT version();