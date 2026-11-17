DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    address TEXT,
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(100),
    tax_id VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    role_description VARCHAR(100)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    performed_by VARCHAR(50),
    table_affected VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_details TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT ON project_tasks TO staff_member;
GRANT SELECT, INSERT ON project_assignments TO staff_member;
GRANT INSERT ON audit_logs TO project_manager;
GRANT INSERT ON audit_logs TO staff_member;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building C', 200000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Operations', 'Building A', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Robert', 'Brown', 'robert.brown@corp.com', '2021-03-10', 1);
INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Cloud Migration', '2023-06-01', '2024-06-01', 'active', 1);
INSERT INTO project_tasks (project_id, task_description, priority, deadline) VALUES (1, 'Setup VPC', 1, '2023-07-01 12:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, deadline) VALUES (1, 'Migrate Databases', 2, '2023-08-01 12:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, deadline) VALUES (1, 'Setup Security Groups', 1, '2023-06-15 12:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, deadline) VALUES (1, 'Integrate APIs', 3, '2023-09-01 12:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, deadline) VALUES (1, 'User Testing', 4, '2023-10-01 12:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, deadline) VALUES (1, 'Documentation', 5, '2023-11-01 12:00:00');
INSERT INTO project_assignments (emp_id, task_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (emp_id, task_id, role_description) VALUES (3, 2, 'DBA');
INSERT INTO project_assignments (emp_id, task_id, role_description) VALUES (3, 3, 'Security Analyst');
INSERT INTO project_assignments (emp_id, task_id, role_description) VALUES (1, 4, 'API Specialist');
INSERT INTO project_assignments (emp_id, task_id, role_description) VALUES (3, 5, 'Tester');
INSERT INTO project_assignments (emp_id, task_id, role_description) VALUES (1, 6, 'Tech Writer');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN hire_type VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
INSERT INTO audit_logs (action_type, performed_by, table_affected, severity_level) VALUES ('TABLE_MODIFICATION', 'admin', 'employees', 'LOW');
INSERT INTO audit_logs (action_type, performed_by, table_affected, severity_level) VALUES ('TABLE_MODIFICATION', 'admin', 'projects', 'MEDIUM');
INSERT INTO audit_logs (action_type, performed_by, table_affected, severity_level) VALUES ('TABLE_MODIFICATION', 'admin', 'departments', 'LOW');
INSERT INTO audit_logs (action_type, performed_by, table_affected, severity_level) VALUES ('USER_CREATION', 'admin', 'users', 'HIGH');
INSERT INTO audit_logs (action_type, performed_by, table_affected, severity_level) VALUES ('PERMISSION_GRANT', 'admin', 'permissions', 'MEDIUM');
INSERT INTO audit_logs (action_type, performed_by, table_affected, severity_level) VALUES ('DATA_SEEDING', 'admin', 'all', 'LOW');
UPDATE projects SET budget_estimate = 50000.00 WHERE project_name = 'Cloud Migration';
UPDATE employees SET active_status = TRUE WHERE emp_id = 1;
UPDATE departments SET internal_code = 'ENG01' WHERE dept_name = 'Engineering';
UPDATE departments SET internal_code = 'HR01' WHERE dept_name = 'Human Resources';
UPDATE departments SET internal_code = 'MKT01' WHERE dept_name = 'Marketing';
UPDATE departments SET internal_code = 'FIN01' WHERE dept_name = 'Finance';
UPDATE departments SET internal_code = 'OPS01' WHERE dept_name = 'Operations'