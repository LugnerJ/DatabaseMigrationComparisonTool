DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'pending'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_row_id INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT ALL PRIVILEGES ON departments TO manager_user;
GRANT ALL PRIVILEGES ON employees TO manager_user;
GRANT ALL PRIVILEGES ON projects TO manager_user;
GRANT ALL PRIVILEGES ON tasks TO manager_user;
GRANT ALL PRIVILEGES ON task_comments TO manager_user;
GRANT ALL PRIVILEGES ON project_assignments TO manager_user;
GRANT ALL PRIVILEGES ON audit_logs TO manager_user;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'San Francisco', 2000000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Sales', 'Chicago', 1500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('HR', 'Austin', 800000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Legal', 'Washington', 1200000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 105000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Johnson', 'bob.j@corp.com', 80000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Alice', 'Brown', 'alice.b@corp.com', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Charlie', 'Davis', 'charlie.d@corp.com', 70000);

INSERT INTO projects (project_name, start_date, department_id) VALUES ('Cloud Migration', '2023-01-01', 1);
INSERT INTO projects (project_name, start_date, department_id) VALUES ('Q3 Marketing Campaign', '2023-04-15', 2);
INSERT INTO projects (project_name, start_date, department_id) VALUES ('Internal Portal Redesign', '2023-06-01', 1);

INSERT INTO tasks (project_id, assigned_to, task_description, status) VALUES (1, 1, 'Setup AWS VPC', 'in-progress');
INSERT INTO tasks (project_id, assigned_to, task_description, status) VALUES (1, 2, 'Configure RDS', 'pending');
INSERT INTO tasks (project_id, assigned_to, task_description, status) VALUES (2, 3, 'Create Social Media Ads', 'pending');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN years_of_service INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE tasks ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE audit_logs ADD COLUMN user_responsible VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN time_commitment_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN status_update VARCHAR(255);