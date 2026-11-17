DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE,
    phone_number VARCHAR(20),
    address TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    notes TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    reviewer_id INTEGER REFERENCES employees(id),
    priority_level VARCHAR(20),
    task_type VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO team_lead;
GRANT SELECT, INSERT, UPDATE ON projects TO team_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO team_lead;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN internal_comment TEXT;
ALTER TABLE project_tasks ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building E', 750000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'jdoe@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jsmith@example.com', 2, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Johnson', 'ajohnson@example.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Brown', 'bbrown@example.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'cdavis@example.com', 4, 90000);

INSERT INTO projects (title, description, manager_id, status) VALUES ('Cloud Migration', 'Migrate legacy infrastructure', 1, 'In Progress');
INSERT INTO projects (title, description, manager_id, status) VALUES ('Brand Refresh', 'Update corporate logo', 4, 'Planned');
INSERT INTO projects (title, description, manager_id, status) VALUES ('Salary Audit', 'Perform internal audit', 5, 'Active');
INSERT INTO projects (title, description, manager_id, status) VALUES ('AI Research', 'Develop NLP models', 3, 'Active');
INSERT INTO projects (title, description, manager_id, status) VALUES ('Office Expansion', 'Renovate building E', 2, 'Planned');

INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (1, 'Inventory Assets', 1, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (1, 'Backup Database', 3, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (2, 'Design Mockups', 4, TRUE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (3, 'Review Payroll', 5, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (4, 'Training Models', 3, FALSE);