DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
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
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE,
    skills TEXT[],
    preferences TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    summary TEXT,
    notes TEXT
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    role VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    category VARCHAR(100),
    tags TEXT[],
    created_by INTEGER REFERENCES employees(id)
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE junior_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO junior_user;
GRANT SELECT ON project_tasks TO junior_user;
INSERT INTO departments (name, code, budget, location) VALUES ('Engineering', 'ENG', 500000.00, 'Building A');
INSERT INTO departments (name, code, budget, location) VALUES ('Marketing', 'MKT', 200000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-10', 95000.00, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-05-15', 75000.00, 'Software Developer');
INSERT INTO projects (name, start_date, status, priority, budget_allocated) VALUES ('Migration Alpha', '2023-01-01', 'In Progress', 1, 50000.00);
INSERT INTO projects (name, start_date, status, priority, budget_allocated) VALUES ('Campaign Beta', '2023-02-01', 'Planning', 2, 25000.00);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, status, category) VALUES (1, 'Schema Design', 'Create core tables', 1, '2023-06-01', 'Done', 'Backend');
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, status, category) VALUES (1, 'API Integration', 'Connect services', 2, '2023-07-01', 'In Progress', 'Backend');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN version_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN work_anniversary DATE;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_date DATE;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_members ADD COLUMN contribution_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN external_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN reason_for_leaving TEXT;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN git_branch_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN pr_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dev_environment_setup TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_mailing_list VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN icebox_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN archived_on TIMESTAMP;
ALTER TABLE projects ADD COLUMN archived_on TIMESTAMP;
ALTER TABLE employees ADD COLUMN retired_on DATE;
ALTER TABLE departments ADD COLUMN archived_on TIMESTAMP