DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS user_john;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER user_john WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commenter_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    assigned_at DATE DEFAULT CURRENT_DATE
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON tasks TO analyst_role;

GRANT manager_role TO user_john;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Chicago', 2000000);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Austin', 1500000);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'San Francisco', 3000000);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Seattle', 2500000);

INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Alice', 'Smith', 'alice@corp.com', 1, 95000, 'Full-time');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Bob', 'Jones', 'bob@corp.com', 1, 85000, 'Full-time');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Charlie', 'Brown', 'charlie@corp.com', 2, 75000, 'Full-time');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('David', 'Davis', 'david@corp.com', 3, 65000, 'Part-time');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Eve', 'Evans', 'eve@corp.com', 4, 105000, 'Full-time');

INSERT INTO projects (title, description, start_date, end_date, priority, department_id) VALUES ('Cloud Migration', 'Move servers to cloud', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (title, description, start_date, end_date, priority, department_id) VALUES ('New Website', 'Redesign portal', '2023-06-01', '2023-11-30', 2, 2);

INSERT INTO tasks (project_id, title, estimated_hours, completed, assigned_to) VALUES (1, 'Setup VPC', 40, TRUE, 1);
INSERT INTO tasks (project_id, title, estimated_hours, completed, assigned_to) VALUES (1, 'Data Backup', 20, FALSE, 2);
INSERT INTO tasks (project_id, title, estimated_hours, completed, assigned_to) VALUES (2, 'Design Homepage', 30, FALSE, 3);

INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (1, 'Completed successfully', 1);
INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (2, 'Still pending data access', 2);

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Cloud Engineer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 2, 'Designer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN kpi_target INTEGER;

ALTER TABLE tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN deadline DATE;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(255);

ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_software VARCHAR(100);
ALTER TABLE departments ADD COLUMN vendor_contact VARCHAR(100);

ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reaction_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edited_by INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;

ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_billed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);