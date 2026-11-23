DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_db_user;
DROP USER IF EXISTS bob_db_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    priority INTEGER,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_db_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_db_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_db_user;
GRANT developer_role TO bob_db_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 100000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 90000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 75000, 1);
INSERT INTO projects (project_id, project_name, description, start_date, budget_allocated, manager_id) VALUES (1, 'Cloud Migration', 'Migrating systems to AWS', '2023-06-01', 50000, 101);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date) VALUES (1, 102, 'Setup VPC', 1, '2023-07-01');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date) VALUES (1, 102, 'Database Schema', 2, '2023-07-15');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date) VALUES (1, 102, 'IAM Configuration', 1, '2023-07-20');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date) VALUES (1, 102, 'Logging Setup', 3, '2023-07-25');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date) VALUES (1, 102, 'Backup Policy', 2, '2023-08-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN remarks TEXT;

UPDATE employees SET middle_name = 'Ann' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'Lee' WHERE emp_id = 102;
UPDATE projects SET complexity_level = 5 WHERE project_id = 1;
UPDATE departments SET contact_email = 'eng@company.com' WHERE dept_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 1;

INSERT INTO project_members (project_id, emp_id, role_title) VALUES (1, 101, 'Lead');
INSERT INTO project_members (project_id, emp_id, role_title) VALUES (1, 102, 'Developer');

DELETE FROM project_tasks WHERE priority > 5;
DELETE FROM departments WHERE dept_name = 'Internal Ops';

-- Final verification placeholder
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM departments;
SELECT * FROM project_tasks;
SELECT * FROM project_members;