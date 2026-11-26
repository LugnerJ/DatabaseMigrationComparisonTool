DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS dev_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_details(employee_id),
    priority_level INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    status_code VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    description TEXT,
    assigned_to INTEGER REFERENCES employee_details(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 1)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_description VARCHAR(100),
    start_date DATE,
    utilization_percentage INTEGER
);

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0,
    is_locked BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employee_details TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT developer_role TO dev_user;

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN LinkedIn_url TEXT;
ALTER TABLE employee_details ADD COLUMN github_username VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN home_address TEXT;
ALTER TABLE employee_details ADD COLUMN nationality VARCHAR(50);

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(100)[];
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN qc_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN code_review_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employee_details(employee_id);
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent NUMERIC(5, 1);
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Human Resources', 'Building B', 100000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Marketing', 'Building C', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Legal', 'Building E', 150000.00);

INSERT INTO employee_details (employee_id, first_name, last_name, email, salary, department_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 95000.00, 1);
INSERT INTO employee_details (employee_id, first_name, last_name, email, salary, department_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 85000.00, 1);
INSERT INTO employee_details (employee_id, first_name, last_name, email, salary, department_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 75000.00, 2);
INSERT INTO employee_details (employee_id, first_name, last_name, email, salary, department_id) VALUES (104, 'David', 'Davis', 'david@company.com', 65000.00, 3);
INSERT INTO employee_details (employee_id, first_name, last_name, email, salary, department_id) VALUES (105, 'Eve', 'Evans', 'eve@company.com', 110000.00, 4);