DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    assigned_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    role_description TEXT,
    hours_logged NUMERIC(10, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 1500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 3000000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@example.com', 95000.00, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Jones', 'bob@example.com', 88000.00, '2021-03-22');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', 75000.00, '2019-11-01');

INSERT INTO projects (name, status, start_date, end_date, budget_allocated) VALUES ('Cloud Migration', 'Active', '2023-01-01', '2024-01-01', 1000000.00);
INSERT INTO projects (name, status, start_date, end_date, budget_allocated) VALUES ('Web Redesign', 'Planning', '2023-06-01', '2023-12-31', 500000.00);

INSERT INTO project_tasks (project_id, title, priority, assigned_date) VALUES (1, 'Setup AWS environment', 1, CURRENT_TIMESTAMP);
INSERT INTO project_tasks (project_id, title, priority, assigned_date) VALUES (1, 'Database Schema update', 2, CURRENT_TIMESTAMP);
INSERT INTO project_tasks (project_id, title, priority, assigned_date) VALUES (2, 'Wireframe design', 1, CURRENT_TIMESTAMP);

INSERT INTO project_assignments (employee_id, task_id, role_description, hours_logged) VALUES (1, 1, 'Lead Engineer', 40.5);
INSERT INTO project_assignments (employee_id, task_id, role_description, hours_logged) VALUES (2, 2, 'Database Admin', 35.0);
INSERT INTO project_assignments (employee_id, task_id, role_description, hours_logged) VALUES (1, 3, 'Consultant', 10.0);

INSERT INTO audit_logs (entity_name, action_type, executed_by) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_logs (entity_name, action_type, executed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (entity_name, action_type, executed_by) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (entity_name, action_type, executed_by) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (entity_name, action_type, executed_by) VALUES ('project_assignments', 'INSERT', 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN comment TEXT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_hours NUMERIC(5, 2);
ALTER TABLE audit_logs ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3);
ALTER TABLE departments ADD COLUMN office_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN review_status VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_group VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN feedback TEXT;
ALTER TABLE audit_logs ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN working_days VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_code INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_assurance VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_permit_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20)