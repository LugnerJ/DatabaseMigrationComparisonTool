DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    internal_code CHAR(10)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary_level INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    date_of_birth DATE,
    is_full_time BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority_level INTEGER,
    owner_id INTEGER REFERENCES employees(employee_id),
    is_internal BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE,
    category VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    is_completed BOOLEAN DEFAULT FALSE,
    severity VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    is_primary BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed, actual_hours) ON tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building_id INTEGER;
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_trail_info TEXT;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN roadmap_id INTEGER;
ALTER TABLE projects ADD COLUMN sprint_frequency_days INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP;

ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_points INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE tasks ADD COLUMN labels TEXT;

INSERT INTO departments (department_id, name, location, budget, internal_code) VALUES (1, 'Engineering', 'Building A', 500000.00, 'ENG-001');
INSERT INTO departments (department_id, name, location, budget, internal_code) VALUES (2, 'Marketing', 'Building B', 250000.00, 'MKT-002');
INSERT INTO employees (employee_id, first_name, last_name, email, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 'Manager');
INSERT INTO employees (employee_id, first_name, last_name, email, job_title) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 'Developer');
INSERT INTO projects (project_id, project_name, owner_id, project_code) VALUES (101, 'Alpha Migration', 1, 'PRJ-101');
INSERT INTO tasks (task_id, project_id, title, assigned_to) VALUES (1001, 101, 'Database Schema Setup', 2);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (1, 101, 2, 'Lead Developer')