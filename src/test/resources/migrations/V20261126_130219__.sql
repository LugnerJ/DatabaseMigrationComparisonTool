DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS editor_role;
DROP ROLE IF EXISTS db_user_alpha;
DROP ROLE IF EXISTS db_user_beta;

CREATE ROLE manager_role;
CREATE ROLE editor_role;
CREATE ROLE db_user_alpha WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE db_user_beta WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT editor_role TO db_user_alpha;
GRANT manager_role TO db_user_beta;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO editor_role;
GRANT SELECT ON employees TO editor_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO editor_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO editor_role;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'London', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 95000, 'Lead Dev');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (501, 'Migration V1', '2023-01-01', '2023-12-31', 'Active', 102);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (1001, 501, 'Setup Database', 1, '2023-02-01 10:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (1002, 501, 'Write Procedures', 2, '2023-03-01 10:00:00');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated) VALUES (5001, 101, 1001, 40);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated) VALUES (5002, 102, 1002, 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN salary SET DATA TYPE BIGINT;
ALTER TABLE project_tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(255);
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;

INSERT INTO departments (dept_id, dept_name, location, budget, phone_extension) VALUES (3, 'Sales', 'Berlin', 300000.00, '444');
INSERT INTO departments (dept_id, dept_name, location, budget, phone_extension) VALUES (4, 'Marketing', 'Paris', 250000.00, '555');
INSERT INTO departments (dept_id, dept_name, location, budget, phone_extension) VALUES (5, 'Support', 'Tokyo', 150000.00, '666');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title, middle_name) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', 2, '2022-05-10', 60000, 'HR Spec', 'Ann');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title, middle_name) VALUES (104, 'Bob', 'White', 'bwhite@corp.com', 3, '2022-06-15', 70000, 'Sales Rep', 'Ray');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, category) VALUES (502, 'Alpha Launch', '2023-06-01', '2024-06-01', 'Planning', 102, 'Marketing');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, category) VALUES (503, 'Internal Portal', '2023-07-01', '2023-12-01', 'Active', 101, 'IT');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, estimated_hours, actual_hours) VALUES (1003, 502, 'Market Research', 3, '2023-07-15 09:00:00', 80, 0);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, estimated_hours, actual_hours) VALUES (1004, 503, 'UI Design', 2, '2023-08-01 09:00:00', 120, 10);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated) VALUES (5003, 103, 1003, 40);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated) VALUES (5004, 104, 1004, 30);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated) VALUES (5005, 101, 1004, 50);

ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN role_in_task VARCHAR(50);
ALTER TABLE employees ADD COLUMN seniority_years INTEGER;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN note TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;