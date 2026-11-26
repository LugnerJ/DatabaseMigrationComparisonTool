DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS editor_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    details TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE editor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT, UPDATE ON tasks TO editor_user;
GRANT SELECT ON projects TO editor_user;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'HR', 'Building C', 100000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 90000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-01', 75000);

INSERT INTO projects (proj_id, proj_name, start_date, end_date, status, manager_id) VALUES (500, 'Cloud Migration', '2024-01-01', '2024-12-31', 'Active', 101);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status, manager_id) VALUES (501, 'Brand Refresh', '2024-02-01', '2024-06-01', 'Planning', 103);

INSERT INTO tasks (task_id, proj_id, title, priority, assigned_to, deadline, details) VALUES (1001, 500, 'Setup Database', 1, 101, '2024-02-01', 'Setup RDS instances');
INSERT INTO tasks (task_id, proj_id, title, priority, assigned_to, deadline, details) VALUES (1002, 500, 'Code API', 2, 102, '2024-03-01', 'Implement REST endpoints');
INSERT INTO tasks (task_id, proj_id, title, priority, assigned_to, deadline, details) VALUES (1003, 501, 'Design Logo', 1, 103, '2024-03-15', 'High resolution assets');

INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, hours_allocated) VALUES (9001, 500, 101, 'Lead', 400);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, hours_allocated) VALUES (9002, 500, 102, 'Developer', 800);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, hours_allocated) VALUES (9003, 501, 103, 'Designer', 200);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;

UPDATE projects SET progress_pct = 25 WHERE proj_id = 500;
UPDATE projects SET progress_pct = 10 WHERE proj_id = 501;

UPDATE tasks SET difficulty_level = 'Hard' WHERE task_id = 1001;
UPDATE tasks SET difficulty_level = 'Medium' WHERE task_id = 1002;
UPDATE tasks SET difficulty_level = 'Easy' WHERE task_id = 1003;

UPDATE departments SET is_remote = FALSE WHERE dept_id = 1;
UPDATE departments SET is_remote = TRUE WHERE dept_id = 2;
UPDATE departments SET is_remote = FALSE WHERE dept_id = 3;

ALTER TABLE employees RENAME COLUMN hire_date TO joined_date;
ALTER TABLE projects RENAME COLUMN proj_name TO title;
ALTER TABLE tasks RENAME COLUMN details TO notes;

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN department_code CHAR(5);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN client_ref VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN;
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN efficiency_score NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;

UPDATE tasks SET is_completed = FALSE;
UPDATE departments SET capacity = 50;
UPDATE projects SET budget_estimate = 10000;
UPDATE project_assignments SET efficiency_score = 1.00;

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;

INSERT INTO departments (dept_id, name, location, budget, capacity, region_id) VALUES (4, 'Sales', 'Building D', 300000, 30, 10);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, joined_date, salary, phone_number) VALUES (104, 'Dave', 'Wilson', 'dave@company.com', 4, '2022-06-01', 60000, '555-0104');
INSERT INTO projects (proj_id, title, start_date, end_date, status, manager_id, progress_pct, budget_estimate) VALUES (502, 'Market Expansion', '2024-05-01', '2024-10-01', 'Proposed', 104, 0, 50000);
INSERT INTO tasks (task_id, proj_id, title, priority, assigned_to, deadline, notes, difficulty_level, is_completed) VALUES (1004, 502, 'Client Discovery', 3, 104, '2024-06-01', 'Identify top prospects', 'Medium', FALSE);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, hours_allocated, efficiency_score) VALUES (9004, 502, 104, 'Manager', 100, 1.00);