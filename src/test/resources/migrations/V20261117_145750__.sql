DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_1;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    head_of_department_id INT REFERENCES employees(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INT REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_assignment VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    estimated_hours INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    comments TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT manager_role TO app_user_1;

INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES 
('Alice', 'Smith', 'alice@example.com', 85000.00, 'Senior Developer'),
('Bob', 'Johnson', 'bob@example.com', 95000.00, 'Project Manager'),
('Charlie', 'Brown', 'charlie@example.com', 75000.00, 'Junior Developer'),
('Diana', 'Prince', 'diana@example.com', 120000.00, 'Director'),
('Edward', 'Norton', 'edward@example.com', 80000.00, 'System Administrator'),
('Fiona', 'Gallagher', 'fiona@example.com', 70000.00, 'Designer'),
('George', 'Miller', 'george@example.com', 90000.00, 'DevOps Engineer'),
('Hannah', 'Abbott', 'hannah@example.com', 65000.00, 'Junior Developer'),
('Ian', 'Wright', 'ian@example.com', 88000.00, 'Senior Developer'),
('Jane', 'Doe', 'jane@example.com', 92000.00, 'Lead Architect');

INSERT INTO departments (name, location, head_of_department_id) VALUES 
('Engineering', 'Floor 1', 4),
('Design', 'Floor 2', 6),
('Operations', 'Floor 3', 7);

INSERT INTO projects (name, description, start_date, budget, manager_id) VALUES 
('Project Alpha', 'Cloud Migration', '2023-01-01', 500000.00, 2),
('Project Beta', 'UI Redesign', '2023-02-01', 250000.00, 2),
('Project Gamma', 'Security Audit', '2023-03-01', 150000.00, 4);

INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES 
(1, 1, 'Lead'),
(1, 3, 'Support'),
(2, 6, 'Designer'),
(3, 5, 'Security Specialist');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES 
(1, 1, 'Infrastructure Setup', 1, 40),
(1, 3, 'Database Migration', 2, 80),
(2, 6, 'Landing Page Mockup', 1, 20),
(3, 5, 'Firewall Configuration', 1, 30),
(1, 1, 'Docker Containerization', 2, 60),
(2, 6, 'Asset Optimization', 3, 10),
(3, 5, 'Penetration Testing', 2, 50),
(1, 3, 'Documentation', 3, 15),
(2, 6, 'CSS Refactoring', 2, 25),
(3, 5, 'Vulnerability Patching', 1, 45);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_of INT;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_cost NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN creation_year INT;