DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    client_name VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(20) DEFAULT 'pending',
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(10),
    performed_by VARCHAR(50),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 200000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority) VALUES (101, 'Cloud Migration', '2023-01-01', '2024-12-31', 5);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@example.com', 1, '2020-05-15', 85000, 'Senior Engineer');
INSERT INTO employee_tasks (task_id, emp_id, task_description, due_date) VALUES (1, 1, 'Refactor Database', '2024-06-01');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (1, 1, 101, 'Lead Architect', 160);
INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('employees', 'INSERT', 'admin', 'Created new record');

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON employee_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_manager;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE employee_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE employee_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN affected_rows INTEGER;
ALTER TABLE employee_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN verified_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN room_number INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN retirement_age INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE employee_tasks ADD COLUMN category_tag VARCHAR(30);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN languages_spoken VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN transaction_ref VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN work_permit_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN client_ip_address VARCHAR(45);
ALTER TABLE employee_tasks ADD COLUMN attachment_path VARCHAR(255);