DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    budget_allocation NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    estimated_end_date DATE,
    priority_rank INTEGER DEFAULT 5,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(id),
    log_entry TEXT NOT NULL,
    author_id INTEGER REFERENCES employees(id),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    employee_id INTEGER NOT NULL REFERENCES employees(id),
    assigned_role VARCHAR(100),
    allocation_start DATE NOT NULL,
    allocation_end DATE
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_logs TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_logs TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (name, location_code, budget_allocation) VALUES ('Engineering', 'NYC-01', 500000.00);
INSERT INTO departments (name, location_code, budget_allocation) VALUES ('Marketing', 'LON-02', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice.smith@example.com', '2020-01-15', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob.jones@example.com', '2021-03-22', 88000);
INSERT INTO projects (department_id, project_name, start_date, status) VALUES (1, 'Cloud Migration', '2023-06-01', 'active');
INSERT INTO projects (department_id, project_name, start_date, status) VALUES (2, 'Brand Refresh', '2023-08-15', 'active');
INSERT INTO project_tasks (project_id, title, description, assigned_to, completion_percentage) VALUES (1, 'Define Schema', 'Create initial database schema', 1, 100);
INSERT INTO project_tasks (project_id, title, description, assigned_to, completion_percentage) VALUES (1, 'Setup API', 'Configure REST endpoints', 2, 50);
INSERT INTO task_logs (task_id, log_entry, author_id) VALUES (1, 'Schema design finalized', 1);
INSERT INTO task_logs (task_id, log_entry, author_id) VALUES (2, 'API skeleton created', 2);
INSERT INTO project_assignments (project_id, employee_id, assigned_role, allocation_start) VALUES (1, 1, 'Lead Developer', '2023-06-01');
INSERT INTO project_assignments (project_id, employee_id, assigned_role, allocation_start) VALUES (1, 2, 'Back-end Dev', '2023-06-15');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN office_address VARCHAR(500);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN utilization_rate INTEGER DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN mobile_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN requires_review BOOLEAN DEFAULT FALSE;
ALTER TABLE task_logs ADD COLUMN environment VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN debug_info TEXT;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN skill_tags VARCHAR(500);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(100);
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(100);
ALTER TABLE task_logs ADD COLUMN error_code VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN industry_sector VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);