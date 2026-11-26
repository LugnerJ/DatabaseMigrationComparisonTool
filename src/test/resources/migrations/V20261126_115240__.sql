DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employee_details(employee_id),
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    completion_percentage INT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_employee_id INT REFERENCES employee_details(employee_id),
    description TEXT,
    priority INT,
    estimated_hours INT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employee_details(employee_id),
    role_description VARCHAR(255),
    start_date DATE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employee_details TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employee_details TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 2000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Chicago', 1000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Austin', 3500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Seattle', 4500000.00);
INSERT INTO employee_details (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00);
INSERT INTO employee_details (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 88000.00);
INSERT INTO employee_details (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 72000.00);
INSERT INTO employee_details (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Diana', 'Prince', 'diana@company.com', '2022-07-10', 65000.00);
INSERT INTO employee_details (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Edward', 'Norton', 'edward@company.com', '2023-01-20', 78000.00);
INSERT INTO projects (title, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 'In Progress');
INSERT INTO projects (title, start_date, end_date, manager_id, status) VALUES ('Brand Refresh', '2024-02-01', '2024-06-01', 3, 'Planned');
INSERT INTO projects (title, start_date, end_date, manager_id, status) VALUES ('HR System Upgrade', '2024-03-01', '2024-09-01', 4, 'In Progress');
INSERT INTO projects (title, start_date, end_date, manager_id, status) VALUES ('Network Infrastructure', '2024-04-01', '2024-10-01', 2, 'Planning');
INSERT INTO projects (title, start_date, end_date, manager_id, status) VALUES ('Annual Audit', '2024-11-01', '2024-12-01', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_employee_id, description, priority, estimated_hours) VALUES (1, 1, 'AWS Architecture Design', 1, 80);
INSERT INTO project_tasks (project_id, assigned_employee_id, description, priority, estimated_hours) VALUES (1, 2, 'Database Migration Scripting', 2, 120);
INSERT INTO project_tasks (project_id, assigned_employee_id, description, priority, estimated_hours) VALUES (2, 3, 'Market Analysis', 3, 40);
INSERT INTO project_tasks (project_id, assigned_employee_id, description, priority, estimated_hours) VALUES (3, 4, 'System Configuration', 2, 60);
INSERT INTO project_tasks (project_id, assigned_employee_id, description, priority, estimated_hours) VALUES (4, 2, 'Cabling and Router Setup', 1, 100);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN city VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN state VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN country VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN actual_spend NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_rank INT;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN dependencies TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN head_of_department INT;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN access_level INT;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN working_hours_start TIME;
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('departments', 'INIT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('employee_details', 'INIT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('projects', 'INIT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('project_tasks', 'INIT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('project_milestones', 'INIT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('project_assignments', 'INIT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('audit_logs', 'INIT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('users', 'INIT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('permissions', 'INIT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('database', 'INIT', 'admin');