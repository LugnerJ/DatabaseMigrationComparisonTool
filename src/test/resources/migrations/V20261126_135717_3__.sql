DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'San Francisco');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 1, '2020-01-15', 95000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Bob', 'Jones', 'bob.jones@corp.com', 1, '2021-03-22', 80000, 'Developer');

INSERT INTO projects (title, start_date, end_date, manager_id, status, description) 
VALUES ('Cloud Migration', '2023-06-01', '2024-06-01', 1, 'In Progress', 'Migrate legacy systems to cloud');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date, notes) 
VALUES (1, 'Setup VPC', 1, 2, '2023-07-01', 'High priority network setup');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date, notes) 
VALUES (1, 'Database Refactor', 2, 2, '2023-08-01', 'Optimize indices');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date, notes) 
VALUES (1, 'IAM Configuration', 3, 2, '2023-09-01', 'Security audit requirements');

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Lead Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN external_client_id INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN primary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;