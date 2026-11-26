DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    priority INTEGER,
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON project_tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Chicago', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Austin', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Boston', 400000.00);

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 95000, 'Developer');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob.jones@corp.com', '2021-03-22', 88000, 'Developer');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie.brown@corp.com', '2019-06-10', 75000, 'Manager');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'David', 'Davis', 'david.davis@corp.com', '2022-09-01', 65000, 'Sales Rep');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (5, 'Eve', 'Evans', 'eve.evans@corp.com', '2018-11-12', 105000, 'Analyst');

INSERT INTO projects (project_name, dept_id, start_date, end_date, status) VALUES ('Migration A', 1, '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (project_name, dept_id, start_date, end_date, status) VALUES ('Campaign X', 2, '2023-02-01', '2023-08-30', 'Completed');
INSERT INTO projects (project_name, dept_id, start_date, end_date, status) VALUES ('Audit Y', 5, '2023-05-01', '2023-11-30', 'Planned');

INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Backend Setup', 1, '2023-03-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Frontend UI', 2, '2023-05-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (2, 'Design Assets', 1, '2023-03-15');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (3, 'Review Records', 1, '2023-06-01');

INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (1, 1, '2023-01-10');
INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (2, 2, '2023-03-05');
INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (3, 3, '2023-02-10');
INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (5, 4, '2023-05-10');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 2;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN status SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'Junior';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Unknown';
ALTER TABLE projects ALTER COLUMN start_date SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN due_date SET NOT NULL;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN task_id SET NOT NULL;
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'Open';
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER DEFAULT 40;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'Full-Time';
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN feedback TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN external_ref VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN quality_score INTEGER;