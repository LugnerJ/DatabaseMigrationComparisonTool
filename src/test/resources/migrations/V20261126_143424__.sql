DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    code CHAR(5) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    region_id INTEGER,
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    phone_number VARCHAR(20),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20),
    internal_id UUID DEFAULT gen_random_uuid(),
    status VARCHAR(50)
);
CREATE TABLE employee_tasks (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    is_urgent BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    notes TEXT,
    category VARCHAR(100),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    quality_rating INTEGER
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    employee_id INTEGER REFERENCES employees(id),
    start_date DATE,
    end_date DATE,
    role_description TEXT,
    allocated_percentage INTEGER,
    is_remote BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50),
    phase VARCHAR(50),
    budget_allocation NUMERIC(15, 2),
    milestones_met INTEGER,
    client_name VARCHAR(255),
    risk_level VARCHAR(20)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (name, location, budget, code) VALUES ('Engineering', 'Building A', 5000000.00, 'ENG01');
INSERT INTO departments (name, location, budget, code) VALUES ('Human Resources', 'Building B', 1000000.00, 'HR001');
INSERT INTO departments (name, location, budget, code) VALUES ('Marketing', 'Building C', 2500000.00, 'MKT01');
INSERT INTO departments (name, location, budget, code) VALUES ('Sales', 'Building D', 3000000.00, 'SAL01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, '2019-03-22', 72000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Johnson', 'alice.johnson@example.com', 1, '2021-06-01', 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Brown', 'bob.brown@example.com', 3, '2022-09-10', 60000.00);
INSERT INTO employee_tasks (employee_id, title, priority, complexity_score) VALUES (1, 'Database Migration', 1, 10);
INSERT INTO employee_tasks (employee_id, title, priority, complexity_score) VALUES (2, 'Policy Review', 2, 5);
INSERT INTO employee_tasks (employee_id, title, priority, complexity_score) VALUES (3, 'API Integration', 1, 8);
INSERT INTO employee_tasks (employee_id, title, priority, complexity_score) VALUES (4, 'Social Media Campaign', 3, 4);
INSERT INTO project_assignments (project_name, employee_id, start_date, role_description, allocated_percentage) VALUES ('Apollo', 1, '2023-01-01', 'Lead Architect', 100);
INSERT INTO project_assignments (project_name, employee_id, start_date, role_description, allocated_percentage) VALUES ('Zeus', 3, '2023-02-15', 'Backend Developer', 80);
INSERT INTO project_assignments (project_name, employee_id, start_date, role_description, allocated_percentage) VALUES ('Hermes', 4, '2023-03-01', 'Content Creator', 50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN nickname VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN priority_status VARCHAR(20);
UPDATE employees SET status = 'ACTIVE' WHERE id > 0;
UPDATE departments SET description = 'Main department for core software development' WHERE name = 'Engineering';
UPDATE employee_tasks SET is_urgent = TRUE WHERE priority = 1;
UPDATE project_assignments SET risk_level = 'LOW' WHERE allocated_percentage > 50;
CREATE TABLE audit_logs (id SERIAL PRIMARY KEY, action TEXT, log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE configuration (key VARCHAR(255) PRIMARY KEY, value TEXT);
CREATE TABLE features (id SERIAL PRIMARY KEY, feature_name VARCHAR(255), enabled BOOLEAN);
INSERT INTO features (feature_name, enabled) VALUES ('logging', true), ('metrics', true), ('caching', false);
INSERT INTO configuration (key, value) VALUES ('env', 'production'), ('version', '1.0.0');
INSERT INTO audit_logs (action) VALUES ('Migration Started');
INSERT INTO audit_logs (action) VALUES ('Tables Created');
INSERT INTO audit_logs (action) VALUES ('Users Configured');
INSERT INTO audit_logs (action) VALUES ('Permissions Applied');
INSERT INTO audit_logs (action) VALUES ('Migration Completed');
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employee_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE employees ALTER COLUMN hire_date SET NOT NULL;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN allocated_percentage SET DEFAULT 0;
ALTER TABLE employee_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN is_remote SET DEFAULT FALSE;
ALTER TABLE employee_tasks ALTER COLUMN is_urgent SET DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN sync_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_pic_url TEXT;
ALTER TABLE project_assignments ADD COLUMN client_email VARCHAR(255);
ALTER TABLE employee_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE departments ADD COLUMN head_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN estimated_finish_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN internal_notes TEXT;
ALTER TABLE employee_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN address_line1 TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE project_assignments ADD COLUMN sub_project_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN address_line2 TEXT;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN template_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN partner_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;