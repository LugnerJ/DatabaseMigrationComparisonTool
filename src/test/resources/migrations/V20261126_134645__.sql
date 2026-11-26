DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location_city VARCHAR(50),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    active_status BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    is_active BOOLEAN
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    complexity_score INTEGER,
    status VARCHAR(20)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_on TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_title VARCHAR(50),
    start_date DATE
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments, employees, projects, tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO analyst_user;
GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON tasks TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget_allocation) VALUES (1, 'Engineering', 'ENG', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget_allocation) VALUES (2, 'Marketing', 'MKT', 'San Francisco', 250000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget_allocation) VALUES (3, 'HR', 'HRD', 'Austin', 100000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget_allocation) VALUES (4, 'Sales', 'SLS', 'Chicago', 300000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget_allocation) VALUES (5, 'Finance', 'FIN', 'Boston', 400000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, active_status) VALUES (101, 'Alice', 'Smith', 'alice.s@corp.com', '2020-01-15', 95000, 1, TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, active_status) VALUES (102, 'Bob', 'Jones', 'bob.j@corp.com', '2019-05-22', 88000, 1, TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, active_status) VALUES (103, 'Charlie', 'Davis', 'charlie.d@corp.com', '2021-08-10', 75000, 2, TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, active_status) VALUES (104, 'Diana', 'Prince', 'diana.p@corp.com', '2018-11-02', 120000, 5, TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, is_active) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 101, TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, is_active) VALUES (2, 'New Web Portal', '2023-06-01', '2024-06-01', 2, 102, TRUE);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score, status) VALUES (1, 1, 'Architecture Design', 101, '2023-02-01', 10, 'COMPLETED');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score, status) VALUES (2, 1, 'Database Schema Setup', 102, '2023-03-01', 8, 'IN_PROGRESS');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score, status) VALUES (3, 2, 'UI Mockups', 103, '2023-07-15', 5, 'PENDING');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score, status) VALUES (4, 2, 'API Integration', 101, '2023-08-20', 9, 'PENDING');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score, status) VALUES (5, 1, 'Security Review', 104, '2023-09-01', 7, 'PENDING');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score, status) VALUES (6, 1, 'Load Testing', 102, '2023-10-01', 6, 'PENDING');
INSERT INTO task_comments (task_id, user_id, comment_text, created_on) VALUES (1, 101, 'Architecture finalized', CURRENT_TIMESTAMP);
INSERT INTO task_comments (task_id, user_id, comment_text, created_on) VALUES (2, 102, 'Table structure defined', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (project_id, emp_id, role_title, start_date) VALUES (1, 101, 'Project Lead', '2023-01-01');
INSERT INTO project_assignments (project_id, emp_id, role_title, start_date) VALUES (1, 102, 'Database Admin', '2023-01-01');
INSERT INTO project_assignments (project_id, emp_id, role_title, start_date) VALUES (2, 103, 'Frontend Developer', '2023-06-01');
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_cap NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS severity_level VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_remote BOOLEAN DEFAULT FALSE;
UPDATE departments SET region_code = 'US-E' WHERE dept_id = 1;
UPDATE departments SET region_code = 'US-W' WHERE dept_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE projects SET budget_cap = 150000.00 WHERE project_id = 1;
UPDATE tasks SET severity_level = 'HIGH' WHERE task_id = 1;
UPDATE task_comments SET is_public = TRUE WHERE comment_id = 1;
UPDATE project_assignments SET is_remote = TRUE WHERE assignment_id = 1;
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget_allocation) VALUES (6, 'Logistics', 'LOG', 'Seattle', 200000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget_allocation) VALUES (7, 'Research', 'RND', 'Denver', 600000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget_allocation) VALUES (8, 'Support', 'SPT', 'Atlanta', 150000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget_allocation) VALUES (9, 'Operations', 'OPS', 'Dallas', 250000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget_allocation) VALUES (10, 'Legal', 'LEG', 'Washington', 350000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, active_status) VALUES (105, 'Frank', 'Castle', 'frank.c@corp.com', '2022-01-01', 90000, 6, TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, active_status) VALUES (106, 'Grace', 'Hopper', 'grace.h@corp.com', '2021-02-15', 110000, 7, TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, active_status) VALUES (107, 'Hank', 'Pym', 'hank.p@corp.com', '2020-03-20', 95000, 7, TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, active_status) VALUES (108, 'Ivy', 'Pepper', 'ivy.p@corp.com', '2022-06-01', 70000, 8, TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, active_status) VALUES (109, 'Jack', 'Napier', 'jack.n@corp.com', '2019-10-10', 85000, 9, TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, is_active, budget_cap) VALUES (3, 'Supply Chain Opt', '2023-02-01', '2023-11-01', 3, 105, TRUE, 100000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, is_active, budget_cap) VALUES (4, 'Deep Learning', '2023-04-01', '2024-04-01', 1, 106, TRUE, 300000.00);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score, status, severity_level) VALUES (7, 3, 'Inventory Audit', 105, '2023-05-01', 4, 'IN_PROGRESS', 'MEDIUM');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score, status, severity_level) VALUES (8, 4, 'Data Cleaning', 107, '2023-05-15', 9, 'IN_PROGRESS', 'HIGH');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score, status, severity_level) VALUES (9, 4, 'Model Training', 106, '2023-06-01', 10, 'PENDING', 'CRITICAL');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score, status, severity_level) VALUES (10, 3, 'Vendor Review', 105, '2023-07-01', 5, 'PENDING', 'LOW');
INSERT INTO task_comments (task_id, user_id, comment_text, created_on, is_public) VALUES (7, 105, 'Audit started', CURRENT_TIMESTAMP, TRUE);
INSERT INTO task_comments (task_id, user_id, comment_text, created_on, is_public) VALUES (8, 107, 'Normalization complete', CURRENT_TIMESTAMP, TRUE);
INSERT INTO task_comments (task_id, user_id, comment_text, created_on, is_public) VALUES (9, 106, 'Waiting for cluster', CURRENT_TIMESTAMP, FALSE);
INSERT INTO task_comments (task_id, user_id, comment_text, created_on, is_public) VALUES (10, 105, 'Contract drafts ready', CURRENT_TIMESTAMP, TRUE);
INSERT INTO project_assignments (project_id, emp_id, role_title, start_date, is_remote) VALUES (3, 105, 'Logistics Lead', '2023-02-01', FALSE);
INSERT INTO project_assignments (project_id, emp_id, role_title, start_date, is_remote) VALUES (4, 106, 'Data Architect', '2023-04-01', TRUE);
INSERT INTO project_assignments (project_id, emp_id, role_title, start_date, is_remote) VALUES (4, 107, 'Data Analyst', '2023-04-01', TRUE);
INSERT INTO project_assignments (project_id, emp_id, role_title, start_date, is_remote) VALUES (2, 108, 'UX Support', '2023-06-01', FALSE);
INSERT INTO project_assignments (project_id, emp_id, role_title, start_date, is_remote) VALUES (1, 109, 'Ops Support', '2023-01-01', FALSE);
COMMIT;