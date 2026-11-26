DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(20)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT INSERT ON task_comments TO developer_role;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Design', 'San Francisco', 200000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 85000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (5001, 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 101);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date, status) VALUES (9001, 5001, 102, 'Setup VPC', 'Configure VPC and subnets', '2024-02-01', 'OPEN');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (1, 9001, 102, 'Started working on VPC configuration');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (1, 5001, 102, 'Lead Dev', 40);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE projects ADD COLUMN kpi_target VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, cost_center, manager_email) VALUES (3, 'HR', 'Chicago', 150000, 'HR-01', 'CC-100', 'hr@company.com');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, '2022-05-20', 70000, '555-0199');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id, budget_limit) VALUES (5002, 'HR Portal', '2024-06-01', '2024-11-30', 2, 103, 75000);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, status, effort_estimate) VALUES (9002, 5002, 103, 'Draft Policy', 'Review HR policy docs', 'IN-PROGRESS', 20);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (2, 5002, 103, 'Manager', 10);
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (2, 9002, 103, 'Policy drafting in progress');
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET risk_level = 3 WHERE project_name = 'Cloud Migration';
UPDATE tasks SET is_blocking = TRUE WHERE title = 'Setup VPC';
UPDATE departments SET manager_email = 'engineering_lead@company.com' WHERE dept_name = 'Engineering';
UPDATE employees SET address = '123 Main St' WHERE emp_id = 101;
UPDATE employees SET address = '456 Oak Ave' WHERE emp_id = 102;
UPDATE employees SET address = '789 Pine Rd' WHERE emp_id = 103;
UPDATE tasks SET complexity_score = 8 WHERE task_id = 9001;
UPDATE tasks SET complexity_score = 4 WHERE task_id = 9002;
UPDATE projects SET kpi_target = '99.9% Uptime' WHERE project_id = 5001;
UPDATE projects SET kpi_target = '100% Compliance' WHERE project_id = 5002;
SELECT emp_id, first_name, salary FROM employees WHERE salary > 80000;
SELECT project_name, priority FROM projects WHERE start_date > '2024-01-01';
SELECT title, status FROM tasks WHERE assigned_to = 102;
SELECT dept_name, budget FROM departments WHERE budget > 100000;
SELECT comment_id, content FROM task_comments ORDER BY commented_at DESC;
SELECT assignment_id, role_description FROM project_assignments WHERE hours_allocated > 20;