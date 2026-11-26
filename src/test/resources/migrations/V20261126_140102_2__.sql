DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS viewer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority SMALLINT,
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE viewer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO viewer_role;
GRANT SELECT ON employees TO viewer_role;
GRANT SELECT ON projects TO viewer_role;
GRANT SELECT ON project_tasks TO viewer_role;
GRANT SELECT ON project_assignments TO viewer_role;

GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON project_assignments TO manager_role;

GRANT manager_role TO app_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Tokyo', 150000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22', 92000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Robert', 'Brown', 'robert.b@company.com', 2, '2019-11-05', 70000);

INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Web Redesign', '2023-06-01', '2023-09-30', 2, 'Pending');

INSERT INTO project_tasks (project_id, task_description, priority, due_date) VALUES (1, 'Setup environment', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, task_description, priority, due_date) VALUES (1, 'Database audit', 2, '2023-03-01');
INSERT INTO project_tasks (project_id, task_description, priority, due_date) VALUES (2, 'Design mockups', 1, '2023-07-01');

INSERT INTO project_assignments (project_id, emp_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (project_id, emp_id, hours_allocated) VALUES (1, 2, 30);
INSERT INTO project_assignments (project_id, emp_id, hours_allocated) VALUES (2, 3, 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level SMALLINT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'Open';
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;