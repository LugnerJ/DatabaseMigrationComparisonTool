DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    floor_number INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    address TEXT,
    birth_date DATE,
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20),
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(emp_id),
    department_id INTEGER REFERENCES departments(dept_id),
    is_confidential BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20),
    tags TEXT
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(150),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    severity INTEGER,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    created_by VARCHAR(50),
    last_modified_by VARCHAR(50),
    category VARCHAR(30)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN medical_condition_notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(30);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN personal_website TEXT;
ALTER TABLE employees ADD COLUMN travel_preference VARCHAR(50);

ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN sprint_count INTEGER;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN database_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN framework_used VARCHAR(50);
ALTER TABLE projects ADD COLUMN language_used VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN support_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE projects ADD COLUMN uptime_sla_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 1);

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email) VALUES (1, 1, 'John', 'Doe', 'john.doe@company.com');
INSERT INTO projects (project_id, name, owner_id) VALUES (1, 'Database Migration', 1);
INSERT INTO project_tasks (task_id, project_id, title) VALUES (1, 1, 'Setup Tables');