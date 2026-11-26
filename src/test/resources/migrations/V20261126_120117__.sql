DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_base NUMERIC(12, 2)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'OPEN'
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(10),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN difficulty_index INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN;
INSERT INTO departments (department_id, department_name, location_code, budget_limit, internal_code) VALUES (1, 'Engineering', 'US-NY', 5000000.00, 'ENG-001');
INSERT INTO departments (department_id, department_name, location_code, budget_limit, internal_code) VALUES (2, 'Design', 'US-CA', 2000000.00, 'DES-002');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary_base, phone_number) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000.00, '555-0101');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary_base, phone_number) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 80000.00, '555-0102');
INSERT INTO projects (project_id, project_name, start_date, manager_id, is_active, priority_level, budget_total) VALUES (501, 'Core Architecture', '2023-01-01', 101, TRUE, 1, 150000.00);
INSERT INTO projects (project_id, project_name, start_date, manager_id, is_active, priority_level, budget_total) VALUES (502, 'UI Refactor', '2023-02-15', 101, TRUE, 2, 75000.00);
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, status, difficulty_index) VALUES (1001, 501, 'Setup DB Cluster', 40, 'IN_PROGRESS', 5);
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, status, difficulty_index) VALUES (1002, 501, 'API Documentation', 20, 'TODO', 3);
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, status, difficulty_index) VALUES (1003, 502, 'Component Library', 80, 'TODO', 4);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_assigned, is_lead) VALUES (1, 101, 501, 'Lead Architect', TRUE);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_assigned, is_lead) VALUES (2, 102, 501, 'Backend Dev', FALSE);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_assigned, is_lead) VALUES (3, 102, 502, 'Frontend Dev', TRUE);
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('project_assignments', 'INSERT', 'admin');
ALTER TABLE employees ALTER COLUMN salary_base SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 1;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id INTEGER;
ALTER TABLE departments RENAME COLUMN internal_code TO code_alias;
ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE projects RENAME COLUMN budget_total TO total_budget;
ALTER TABLE tasks RENAME COLUMN difficulty_index TO complexity_score;
ALTER TABLE project_assignments RENAME COLUMN is_lead TO lead_status;
ALTER TABLE audit_logs RENAME COLUMN operation_type TO action_type;
ALTER TABLE employees ADD COLUMN status_check INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN priority_tag VARCHAR(20) DEFAULT 'NORMAL';
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(50) DEFAULT 'Main';
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verifier_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER DEFAULT 1;
ALTER TABLE audit_logs ADD COLUMN system_ref VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN environment_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN access_key VARCHAR(100);
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN availability_percent INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN review_status VARCHAR(20) DEFAULT 'PENDING';
ALTER TABLE tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE audit_logs ADD COLUMN remote_ip VARCHAR(45);
ALTER TABLE departments ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_memo TEXT;
ALTER TABLE tasks ADD COLUMN creator_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(255)