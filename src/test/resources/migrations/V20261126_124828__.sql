DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    deadline DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    role_description VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO manager_role;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Sales', 'Building C', 300000);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('HR', 'Building A', 150000);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Legal', 'Building D', 200000);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22', 92000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob.j@company.com', 2, '2019-11-05', 65000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Alice', 'Brown', 'alice.b@company.com', 3, '2022-07-10', 70000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie.d@company.com', 4, '2023-01-20', 55000);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;

ALTER TABLE employees DROP COLUMN active;
ALTER TABLE employees ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE employees RENAME TO staff;
ALTER TABLE staff RENAME COLUMN emp_id TO id;
ALTER TABLE staff RENAME COLUMN first_name TO fname;
ALTER TABLE staff RENAME COLUMN last_name TO lname;
ALTER TABLE staff ADD COLUMN annual_leave_carryover_days INTEGER DEFAULT 0;