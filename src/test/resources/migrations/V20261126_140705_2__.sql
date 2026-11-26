DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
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
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INTEGER
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(200) NOT NULL,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_name VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT manager_role TO app_user;
GRANT developer_role TO app_user;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Design', 'London', 250000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'Marketing', 'Berlin', 300000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, performance_score) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 95000, 1, 9);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, performance_score) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 85000, 1, 8);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, performance_score) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 75000, 2, 7);

INSERT INTO projects (proj_id, title, description, start_date, status, priority, manager_id) VALUES (1001, 'Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', 'in-progress', 1, 101);
INSERT INTO projects (proj_id, title, description, start_date, status, priority, manager_id) VALUES (1002, 'Brand Refresh', 'Update company logo and style guide', '2023-02-01', 'planned', 2, 103);

INSERT INTO project_tasks (task_id, proj_id, task_name, estimated_hours, deadline) VALUES (5001, 1001, 'Setup VPC', 20, '2023-03-01 17:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, estimated_hours, deadline) VALUES (5002, 1001, 'Database Migration', 40, '2023-04-01 17:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, estimated_hours, deadline) VALUES (5003, 1002, 'Create mood board', 10, '2023-03-15 17:00:00+00');

INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role_name) VALUES (9001, 101, 1001, 'Lead');
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role_name) VALUES (9002, 102, 1001, 'Developer');
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role_name) VALUES (9003, 103, 1002, 'Designer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;

UPDATE employees SET salary = salary * 1.05 WHERE performance_score > 8;
UPDATE projects SET status = 'completed' WHERE proj_id = 1001 AND status = 'in-progress';
UPDATE project_tasks SET completed = TRUE WHERE deadline < CURRENT_TIMESTAMP;
UPDATE departments SET budget = budget + 50000 WHERE location = 'New York';
UPDATE project_assignments SET role_name = 'Lead Architect' WHERE emp_id = 101;

DELETE FROM project_tasks WHERE estimated_hours < 5;
DELETE FROM project_assignments WHERE role_name = 'Intern';
DELETE FROM projects WHERE status = 'cancelled';
DELETE FROM employees WHERE emp_id = 999;
DELETE FROM departments WHERE dept_id = 99;

-- Finalizing structural integrity
ALTER TABLE employees ALTER COLUMN first_name TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(300);
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(200);
ALTER TABLE project_assignments ALTER COLUMN role_name TYPE VARCHAR(100)