DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON tasks TO intern_user;
GRANT SELECT, INSERT ON task_comments TO intern_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, 92000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Bob', 'Brown', 'bob.brown@corp.com', 2, 70000.00);

INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (5001, 'Cloud Migration', '2023-01-01', 102, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (5002, 'Website Overhaul', '2023-02-15', 101, 'Planned');

INSERT INTO tasks (task_id, project_id, title, description, priority, assigned_to) VALUES (9001, 5001, 'Setup Servers', 'Initialize EC2 instances', 1, 101);
INSERT INTO tasks (task_id, project_id, title, description, priority, assigned_to) VALUES (9002, 5001, 'DB Schema', 'Design normalized schema', 1, 102);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (9001, 102, 'Ensure high availability config is set.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (9002, 101, 'Ready for peer review.');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (5001, 101, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (5001, 102, 'Project Manager');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (4, 'Sales', 'Building D', 300000.00, 'SLS-001');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, phone_number) VALUES (104, 'Alice', 'White', 'alice.white@corp.com', 3, 65000.00, '555-0101');
INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority_level) VALUES (5003, 'Q4 Expansion', '2023-10-01', 103, 'Proposed', 2);
INSERT INTO tasks (task_id, project_id, title, description, priority, assigned_to, estimated_hours) VALUES (9003, 5002, 'Logo Design', 'Create branding assets', 2, 103, 20);
INSERT INTO task_comments (task_id, author_id, comment_text, is_deleted) VALUES (9003, 103, 'Waiting for design assets.', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_primary) VALUES (5002, 103, 'Designer', TRUE);

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;