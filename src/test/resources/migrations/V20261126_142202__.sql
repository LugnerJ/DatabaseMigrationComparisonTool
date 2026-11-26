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
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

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

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'London', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'Paris', 150000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'John', 'Doe', 'john.doe@company.com', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 1, 98000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Robert', 'Brown', 'r.brown@company.com', 2, 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (104, 'Emily', 'Davis', 'e.davis@company.com', 3, 75000);

INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (10, 'Alpha', '2023-01-01', '2023-12-31', 'Completed');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (11, 'Beta', '2024-01-01', '2024-06-30', 'In Progress');

INSERT INTO tasks (task_id, project_id, title, priority, assigned_to) VALUES (1, 10, 'Database Setup', 1, 101);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to) VALUES (2, 10, 'Frontend Development', 2, 102);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to) VALUES (3, 11, 'Market Research', 1, 103);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (1, 10, 101, 'Lead Dev', 160);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (2, 10, 102, 'Frontend Dev', 160);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (3, 11, 103, 'Analyst', 80);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(200);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE tasks ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER;

UPDATE employees SET middle_name = 'A' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'B' WHERE emp_id = 102;
UPDATE employees SET middle_name = 'C' WHERE emp_id = 103;
UPDATE employees SET middle_name = 'D' WHERE emp_id = 104;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 3;

UPDATE projects SET client_name = 'Acme Corp' WHERE project_id = 10;
UPDATE projects SET client_name = 'Globex' WHERE project_id = 11;

UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 80 WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 3;

SELECT dept_name, budget FROM departments WHERE budget > 100000;
SELECT first_name, last_name, salary FROM employees WHERE salary > 90000;
SELECT project_name, status FROM projects WHERE status = 'In Progress';
SELECT title, priority FROM tasks WHERE priority = 1;
SELECT role_name, hours_allocated FROM project_assignments WHERE hours_allocated > 50;

SELECT E.first_name, E.last_name, D.dept_name FROM employees E JOIN departments D ON E.dept_id = D.dept_id;
SELECT P.project_name, T.title FROM projects P JOIN tasks T ON P.project_id = T.project_id;
SELECT E.first_name, P.project_name FROM project_assignments PA JOIN employees E ON PA.emp_id = E.emp_id JOIN projects P ON PA.project_id = P.project_id;

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE departments SET budget = budget * 1.10 WHERE dept_name = 'Marketing';

DELETE FROM project_assignments WHERE hours_allocated < 5;
DELETE FROM tasks WHERE priority > 5;