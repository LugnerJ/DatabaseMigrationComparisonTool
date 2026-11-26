DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating SMALLINT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level SMALLINT,
    description TEXT,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER,
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user;
GRANT developer_role TO app_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Chicago', 150000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Austin', 300000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Support', 'Seattle', 200000);

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Johnson', 'alice.j@company.com', 2, 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Brown', 'bob.b@company.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Charlie', 'Davis', 'charlie.d@company.com', 4, 90000);

INSERT INTO projects (project_name, start_date, manager_id, priority_level) VALUES ('Cloud Migration', '2023-01-01', 1, 1);
INSERT INTO projects (project_name, start_date, manager_id, priority_level) VALUES ('Mobile App', '2023-02-01', 2, 2);
INSERT INTO projects (project_name, start_date, manager_id, priority_level) VALUES ('Website Redesign', '2023-03-01', 1, 3);

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Database Schema', 1, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'API Design', 2, 60);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'UI Layout', 3, 80);

INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (1, 2, 'Developer', 120);
INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (2, 3, 'Designer', 150);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

UPDATE employees SET performance_rating = 5 WHERE emp_id = 1;
UPDATE employees SET performance_rating = 4 WHERE emp_id = 2;
UPDATE employees SET performance_rating = 3 WHERE emp_id = 3;
UPDATE employees SET performance_rating = 4 WHERE emp_id = 4;
UPDATE employees SET performance_rating = 5 WHERE emp_id = 5;

UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 75000.00 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 30000.00 WHERE project_id = 3;

UPDATE project_tasks SET priority_score = 10 WHERE task_id = 1;
UPDATE project_tasks SET priority_score = 8 WHERE task_id = 2;
UPDATE project_tasks SET priority_score = 5 WHERE task_id = 3;

ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN is_flagged SET DEFAULT FALSE;

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Frank', 'Miller', 'frank.m@company.com', 5, 65000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Grace', 'Wilson', 'grace.w@company.com', 5, 68000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Henry', 'Moore', 'henry.m@company.com', 4, 72000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Ivy', 'Taylor', 'ivy.t@company.com', 3, 78000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jack', 'Anderson', 'jack.a@company.com', 2, 82000);

UPDATE employees SET remote_work_eligibility = TRUE WHERE dept_id = 1;
UPDATE employees SET remote_work_eligibility = TRUE WHERE dept_id = 2;
UPDATE employees SET remote_work_eligibility = FALSE WHERE dept_id = 5;

ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE project_tasks RENAME COLUMN status TO task_status;
ALTER TABLE projects RENAME COLUMN description TO project_summary;