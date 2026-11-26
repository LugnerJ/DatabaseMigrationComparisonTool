DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(255)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_app_user;
GRANT SELECT, INSERT ON task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000, 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Cloud Migration', 'In Progress', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Website Redesign', 'Planning', 2);
INSERT INTO tasks (title, description, project_id, assigned_to) VALUES ('Setup RDS', 'Configure instances', 1, 1);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial setup complete');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN country VARCHAR(50) DEFAULT 'USA';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
INSERT INTO departments (name, budget, location) VALUES ('R&D', 750000.00, 'Lab Annex');
INSERT INTO projects (project_name, status) VALUES ('Quantum Computing', 'Research');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Alice', 'Wonder', 'alice@corp.com', '2023-05-10');
INSERT INTO tasks (title, project_id) VALUES ('Research Phase 1', 3);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Starting phase one');
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN last_reviewed_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN billing_rate INTEGER;
ALTER TABLE tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE projects ADD COLUMN tag_list TEXT;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN environment_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN sprint_count INTEGER;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE tasks ADD COLUMN failure_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN years_of_service INTEGER;
ALTER TABLE project_assignments ADD COLUMN duration_days INTEGER;
ALTER TABLE tasks ADD COLUMN related_task_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN task_load_score INTEGER;
ALTER TABLE tasks ADD COLUMN bug_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE employees ADD COLUMN retirement_eligibility_date DATE;
ALTER TABLE project_assignments ADD COLUMN performance_review_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE employees ADD COLUMN workspace_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN comments_text TEXT;
ALTER TABLE tasks ADD COLUMN client_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE departments ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);