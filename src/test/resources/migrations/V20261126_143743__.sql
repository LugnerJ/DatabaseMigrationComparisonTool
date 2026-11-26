DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    complexity_score INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    allocation_percentage INTEGER
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN;
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'New York', 'ENG-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 200000.00, 'San Francisco', 'MKT-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 300000.00, 'Chicago', 'SLS-01');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-22', 80000, 1, 'Engineer');
INSERT INTO projects (title, start_date, end_date, priority, manager_id, status, progress_pct) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 'In Progress', 45);
INSERT INTO tasks (proj_id, description, assigned_to, due_date, complexity_score, is_flagged) VALUES (1, 'Setup Kubernetes Cluster', 2, '2023-06-01', 8, FALSE);
INSERT INTO tasks (proj_id, description, assigned_to, due_date, complexity_score, is_flagged) VALUES (1, 'Database Sharding', 1, '2023-07-15', 9, TRUE);
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (1, 1, 'Initial setup started');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (1, 2, 'Still waiting for access credentials');
INSERT INTO project_assignments (proj_id, emp_id, role_name, allocation_percentage) VALUES (1, 1, 'Technical Lead', 100);
INSERT INTO project_assignments (proj_id, emp_id, role_name, allocation_percentage) VALUES (1, 2, 'Developer', 100);
UPDATE departments SET budget = budget * 1.05 WHERE location = 'New York';
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Senior Engineer';
UPDATE projects SET status = 'Completed' WHERE progress_pct = 100;
DELETE FROM task_comments WHERE content = 'Sample delete';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT manager_role TO analyst_user;