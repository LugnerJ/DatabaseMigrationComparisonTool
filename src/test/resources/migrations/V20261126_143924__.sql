DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    deadline DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_title VARCHAR(50)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT ON tasks TO staff_user;

INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 500000, 'Building A');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'Marketing', 200000, 'Building B');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (101, 'Alice', 'Smith', 'alice@example.com', 1, 95000, '2020-01-15');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (102, 'Bob', 'Jones', 'bob@example.com', 1, 85000, '2021-03-22');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', 2, 70000, '2022-06-10');

INSERT INTO projects (project_id, project_name, deadline, manager_id, priority_level, budget_allocated) VALUES (1001, 'Migration Alpha', '2025-12-31', 101, 1, 50000);
INSERT INTO projects (project_id, project_name, deadline, manager_id, priority_level, budget_allocated) VALUES (1002, 'Brand Campaign', '2025-06-01', 103, 2, 30000);

INSERT INTO tasks (task_id, project_id, task_description, is_completed, estimated_hours) VALUES (5001, 1001, 'Setup Database Schemas', TRUE, 10);
INSERT INTO tasks (task_id, project_id, task_description, is_completed, estimated_hours) VALUES (5002, 1001, 'Run Load Tests', FALSE, 40);
INSERT INTO tasks (task_id, project_id, task_description, is_completed, estimated_hours) VALUES (5003, 1002, 'Design Banners', FALSE, 25);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_title) VALUES (1, 101, 1001, 'Lead');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_title) VALUES (2, 102, 1001, 'Developer');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_title) VALUES (3, 103, 1002, 'Coordinator');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE projects SET status = 'Active' WHERE project_id = 1001;
UPDATE projects SET status = 'Planning' WHERE project_id = 1002;
UPDATE tasks SET due_date = '2025-05-01' WHERE task_id = 5001;
UPDATE tasks SET due_date = '2025-06-01' WHERE task_id = 5002;
UPDATE tasks SET due_date = '2025-05-15' WHERE task_id = 5003;
UPDATE project_assignments SET assigned_date = '2024-01-01' WHERE assignment_id = 1;
UPDATE project_assignments SET assigned_date = '2024-01-01' WHERE assignment_id = 2;
UPDATE project_assignments SET assigned_date = '2024-02-01' WHERE assignment_id = 3;