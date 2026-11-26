DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    salary NUMERIC(12,2),
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title TEXT,
    phone_number TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT,
    priority INTEGER,
    budget_allocated NUMERIC(15,2),
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role TEXT,
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    assignee_id INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER,
    notes TEXT,
    is_milestone BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);

INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000.00, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000.00, 1, 'Tech Lead');

INSERT INTO projects (project_name, status, priority, budget_allocated, lead_emp_id) VALUES ('Migration Alpha', 'In Progress', 1, 50000.00, 2);
INSERT INTO projects (project_name, status, priority, budget_allocated, lead_emp_id) VALUES ('Marketing Reach', 'Planning', 2, 30000.00, 1);

INSERT INTO project_members (project_id, emp_id, role, joined_date) VALUES (1, 1, 'Developer', '2023-01-01');
INSERT INTO project_members (project_id, emp_id, role, joined_date) VALUES (1, 2, 'Lead', '2023-01-01');

INSERT INTO project_tasks (project_id, title, assignee_id, completion_percentage, estimated_hours) VALUES (1, 'Database Schema Setup', 1, 100, 20);
INSERT INTO project_tasks (project_id, title, assignee_id, completion_percentage, estimated_hours) VALUES (1, 'Query Optimization', 2, 50, 40);

ALTER TABLE employees ADD COLUMN address_line1 TEXT;
ALTER TABLE employees ADD COLUMN city TEXT;
ALTER TABLE employees ADD COLUMN country TEXT;
ALTER TABLE projects ADD COLUMN version_code TEXT;
ALTER TABLE projects ADD COLUMN phase_name TEXT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;

INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title, address_line1, city, country) VALUES ('Alice', 'Brown', 'alice@corp.com', 75000, 2, 'Manager', 'Main St', 'London', 'UK');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title, address_line1, city, country) VALUES ('Bob', 'White', 'bob@corp.com', 60000, 2, 'Analyst', 'Second Ave', 'Berlin', 'DE');

INSERT INTO project_tasks (project_id, title, assignee_id, completion_percentage, estimated_hours, is_flagged) VALUES (2, 'Campaign Launch', 3, 0, 100, TRUE);
INSERT INTO project_tasks (project_id, title, assignee_id, completion_percentage, estimated_hours, is_flagged) VALUES (2, 'Market Research', 4, 10, 20, FALSE);

ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Remote';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN is_milestone SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;

INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Chicago', 150000.00);
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Charlie', 'Davis', 'charlie@corp.com', 95000, 3, 'CFO');

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE project_tasks SET completion_percentage = 100 WHERE completion_percentage < 100 AND is_flagged = FALSE;

INSERT INTO project_members (project_id, emp_id, role, joined_date) VALUES (2, 3, 'Manager', '2023-02-01');
INSERT INTO project_members (project_id, emp_id, role, joined_date) VALUES (2, 4, 'Analyst', '2023-02-01');