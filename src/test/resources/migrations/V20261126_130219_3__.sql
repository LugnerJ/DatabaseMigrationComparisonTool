DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    metadata TEXT,
    notes TEXT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    title VARCHAR(500),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    progress_percentage INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_code VARCHAR(50),
    role_description TEXT,
    start_date DATE,
    end_date DATE,
    billing_rate NUMERIC(10, 2)
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1000000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2500000.00, 'Building C');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice.smith@company.com', 95000.00, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Jones', 'bob.jones@company.com', 88000.00, '2021-03-22');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Charlie', 'Brown', 'charlie.brown@company.com', 75000.00, '2019-11-05');
INSERT INTO tasks (employee_id, title, description, priority, status, progress_percentage) VALUES (1, 'System Refactor', 'Migrate database to schema v2', 1, 'In Progress', 50);
INSERT INTO tasks (employee_id, title, description, priority, status, progress_percentage) VALUES (1, 'Code Review', 'Review PRs for core module', 2, 'Pending', 0);
INSERT INTO tasks (employee_id, title, description, priority, status, progress_percentage) VALUES (2, 'Documentation', 'Update internal wiki', 3, 'Done', 100);
INSERT INTO project_assignments (employee_id, project_code, role_description, start_date, billing_rate) VALUES (1, 'PRJ-001', 'Lead Developer', '2023-01-01', 150.00);
INSERT INTO project_assignments (employee_id, project_code, role_description, start_date, billing_rate) VALUES (2, 'PRJ-001', 'Junior Developer', '2023-02-01', 100.00);
INSERT INTO project_assignments (employee_id, project_code, role_description, start_date, billing_rate) VALUES (3, 'PRJ-002', 'HR Specialist', '2023-01-10', 90.00);
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN hardware_assignment_code VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(50);
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE departments ADD COLUMN emergency_evacuation_point VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN ticket_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reporter_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE tasks ADD COLUMN dependencies_id_list VARCHAR(255);
ALTER TABLE tasks ADD COLUMN sprint_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN project_manager_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN sitemap_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN slack_channel_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN jira_project_key VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);