DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    manager_id INTEGER
);
CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(20),
    budget_allocated INTEGER,
    manager_emp_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(200),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_logs (
    log_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    log_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_worked INTEGER,
    notes TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    start_date DATE,
    end_date DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_logs TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO junior_developer;
GRANT SELECT ON employees TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT, UPDATE ON tasks TO junior_developer;
GRANT SELECT, INSERT ON task_logs TO junior_developer;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'London', 200000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-20', 1, 70000, 'Developer');
INSERT INTO projects (proj_id, proj_name, start_date, status, budget_allocated, manager_emp_id) VALUES (1, 'Database Migration', '2023-01-01', 'Active', 100000, 101);
INSERT INTO tasks (task_id, proj_id, task_name, description, assigned_to, estimated_hours, is_completed) VALUES (1, 1, 'Schema Design', 'Create core tables', 102, 40, FALSE);
INSERT INTO task_logs (log_id, task_id, hours_worked, notes) VALUES (1, 1, 5, 'Initial design phase');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role, start_date) VALUES (1, 1, 102, 'Backend Developer', '2023-01-02');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_notes TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN storage_bucket_path VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE task_logs ADD COLUMN entry_author VARCHAR(100);
ALTER TABLE task_logs ADD COLUMN environment_info VARCHAR(255);
ALTER TABLE task_logs ADD COLUMN verified_by_manager BOOLEAN;
ALTER TABLE task_logs ADD COLUMN remote_ip_address VARCHAR(45);
ALTER TABLE task_logs ADD COLUMN hardware_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN corporate_division VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN billable_rate_override NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset VARCHAR(10);