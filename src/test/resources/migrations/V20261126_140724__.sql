DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (1, 'Engineering', 'ENG', 'Building A');
INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (2, 'Human Resources', 'HR', 'Building B');
INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (3, 'Finance', 'FIN', 'Building C');
INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (4, 'Marketing', 'MKT', 'Building D');
INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (5, 'Operations', 'OPS', 'Building E');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 1, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 82000, 1, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-10', 75000, 2, 'Recruiter');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2022-01-05', 92000, 3, 'Analyst');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (105, 'Edward', 'Norton', 'ed@company.com', '2023-02-20', 65000, 4, 'Coordinator');

INSERT INTO projects (project_id, project_name, start_date, end_date, budget, dept_id) VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 500000, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, dept_id) VALUES (2, 'HR System Upgrade', '2024-02-01', '2024-06-30', 150000, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, dept_id) VALUES (3, 'Financial Audit', '2024-03-01', '2024-09-30', 200000, 3);

INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (1, 1, 'Architecture Design', 1, 101);
INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (2, 1, 'Database Migration', 2, 102);
INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (3, 2, 'Data Cleaning', 1, 103);
INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (4, 3, 'Ledger Review', 1, 104);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (1, 1, 101, 'Lead', 500);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2, 1, 102, 'Support', 400);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (3, 2, 103, 'Lead', 200);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (4, 3, 104, 'Analyst', 300);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;

UPDATE projects SET status = 'In Progress' WHERE project_id = 1;
UPDATE projects SET status = 'Planned' WHERE project_id = 2;
UPDATE projects SET status = 'In Progress' WHERE project_id = 3;

UPDATE departments SET manager_id = 101 WHERE dept_id = 1;
UPDATE departments SET manager_id = 103 WHERE dept_id = 2;
UPDATE departments SET manager_id = 104 WHERE dept_id = 3;

UPDATE tasks SET estimated_hours = 120 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 80 WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 60 WHERE task_id = 3;
UPDATE tasks SET estimated_hours = 100 WHERE task_id = 4;

UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 2;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 3;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 4;