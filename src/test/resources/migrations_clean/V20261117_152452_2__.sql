DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact VARCHAR(100),
    office_location VARCHAR(100),
    years_of_experience INTEGER DEFAULT 0
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50),
    client_name VARCHAR(255),
    total_estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    is_internal BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP,
    estimated_effort INTEGER,
    is_urgent BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER DEFAULT 1,
    completed_at TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER DEFAULT 100,
    start_date DATE,
    end_date DATE
);
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO projects (name, project_code, priority) VALUES ('Alpha System', 'PROJ-001', 3);
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (1, 'Refactor Database', 1, 'in-progress');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Initial review of the schema performed.');
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_primary VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack_notes TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN remote_team_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN business_unit_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN log_time_total INTERVAL;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE tasks ADD COLUMN original_estimate INTERVAL;
ALTER TABLE tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN approver_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN training_included BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN remote_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN vacation_entitlement INTEGER;
ALTER TABLE project_assignments ADD COLUMN tax_residency_country VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN vendor_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN working_hours_start TIME;
ALTER TABLE departments ADD COLUMN working_hours_end TIME;
ALTER TABLE departments ADD COLUMN holiday_calendar_id INTEGER;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN project_prefix VARCHAR(10);
ALTER TABLE departments ADD COLUMN slack_channel_name VARCHAR(100)