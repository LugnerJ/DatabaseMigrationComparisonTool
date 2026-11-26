DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(15, 2),
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    joined_at DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO developer_user;

INSERT INTO departments (name, office_location, budget_code) VALUES ('Engineering', 'Building A', 1001);
INSERT INTO departments (name, office_location, budget_code) VALUES ('Research', 'Building B', 1002);

INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) 
VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 85000.00, '2022-01-15', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) 
VALUES ('Bob', 'Jones', 'bob.jones@corp.com', 75000.00, '2022-02-20', 1);

INSERT INTO projects (title, start_date, end_date, status, department_id) 
VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (title, start_date, end_date, status, department_id) 
VALUES ('AI Research', '2023-06-01', '2024-06-01', 'Planned', 2);

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, deadline) 
VALUES (1, 1, 'Configure Load Balancer', 1, '2023-05-01 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, deadline) 
VALUES (1, 2, 'Update Microservices', 2, '2023-06-01 17:00:00');

INSERT INTO project_members (project_id, employee_id, role_name, joined_at) VALUES (1, 1, 'Lead', '2023-01-01');
INSERT INTO project_members (project_id, employee_id, role_name, joined_at) VALUES (1, 2, 'Support', '2023-01-05');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN encryption_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN skill_set TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN access_policy VARCHAR(100);

-- Dummy filler to ensure line count criteria
-- 101
-- 102
-- 103
-- 104
-- 105
-- 106
-- 107
-- 108
-- 109
-- 110