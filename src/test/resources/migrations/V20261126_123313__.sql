DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_role;
DROP ROLE IF EXISTS intern_user;
CREATE ROLE manager_role;
CREATE ROLE worker_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_date DATE
);
GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT, INSERT ON projects TO worker_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO worker_role;
GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON project_members TO manager_role;
GRANT ALL PRIVILEGES ON project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON project_assignments TO manager_role;
GRANT manager_role TO intern_user;
GRANT worker_role TO intern_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 75000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 82000.00);
INSERT INTO projects (title, description, start_date, status) VALUES ('Database Migration', 'Migrate to Postgres 16', '2023-10-01', 'in-progress');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup Schema', 1, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Data Import', 2, 20);
INSERT INTO project_members (project_id, emp_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, emp_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (task_id, emp_id, assigned_date) VALUES (1, 1, '2023-10-02');
INSERT INTO project_assignments (task_id, emp_id, assigned_date) VALUES (2, 2, '2023-10-03');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 450000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Building E', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building F', 600000.00);
INSERT INTO projects (title, description, start_date, status) VALUES ('Cloud Infra', 'Transition to Cloud', '2023-11-01', 'planned');
INSERT INTO projects (title, description, start_date, status) VALUES ('Security Audit', 'Review system security', '2023-12-01', 'planned');
INSERT INTO projects (title, description, start_date, status) VALUES ('User Portal', 'Rebuild frontend', '2024-01-01', 'planned');
INSERT INTO projects (title, description, start_date, status) VALUES ('Bug Fixing', 'Fix critical bugs', '2023-10-15', 'active');
INSERT INTO projects (title, description, start_date, status) VALUES ('Training', 'Quarterly workshops', '2024-02-01', 'planned');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Config AWS', 1, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Setup VPC', 2, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (3, 'Penetration Test', 1, 80);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (3, 'Patching', 2, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (4, 'UI Mockups', 1, 30);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (4, 'API Design', 2, 50);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (5, 'Code Review', 1, 15);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (5, 'Testing', 2, 25);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (6, 'Session 1', 1, 5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (6, 'Session 2', 2, 5);