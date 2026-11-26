DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    location VARCHAR(200),
    manager_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(18, 2),
    dept_code CHAR(5)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_date DATE,
    hours_allocated NUMERIC(10, 2)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    task_description TEXT,
    priority_level INTEGER,
    milestone_id INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    record_id INTEGER,
    previous_value TEXT,
    new_value TEXT,
    remote_ip VARCHAR(50),
    session_id UUID
);
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT ON audit_logs TO service_app;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN cubicle_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_extension INTEGER;
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN overhead_rate NUMERIC(5, 4);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'System', 'Admin', 'admin@org.com', '2023-01-01', 100000.00, 'SuperUser');
INSERT INTO departments (dept_id, dept_name, location, manager_id, budget, dept_code) VALUES (1, 'Engineering', 'Building A', 1, 500000.00, 'ENG01');
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, status, priority, description) VALUES (1, 'Migration V1', '2023-01-01', '2024-12-31', 1, 'In Progress', 1, 'Initial Database Setup');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (1, 1, 'Setup Tables', 1, '2023-02-01', 40.00, 1);
INSERT INTO audit_logs (table_name, action_type, performed_by, record_id) VALUES ('projects', 'CREATE', 'admin', 1);
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date, hours_allocated) VALUES (1, 1, 1, 'Lead', '2023-01-01', 40.00);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN updated_by INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_accessed TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN source_ip VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN browser_info TEXT;
ALTER TABLE audit_logs ADD COLUMN execution_time NUMERIC(10, 3);
ALTER TABLE audit_logs ADD COLUMN is_success BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);