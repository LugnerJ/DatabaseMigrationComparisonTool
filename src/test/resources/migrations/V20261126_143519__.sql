DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    established_date DATE,
    internal_code CHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    details TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_since DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building B', 2000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 1500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building A', 800000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building D', 1200000.00);

INSERT INTO employees (dept_id, first_name, last_name, email, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 'Senior Engineer');
INSERT INTO employees (dept_id, first_name, last_name, email, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 'DevOps Lead');
INSERT INTO employees (dept_id, first_name, last_name, email, job_title) VALUES (2, 'Alan', 'Turing', 'alan.t@corp.com', 'Lead Researcher');
INSERT INTO employees (dept_id, first_name, last_name, email, job_title) VALUES (3, 'Bob', 'Ross', 'bob.r@corp.com', 'Sales Manager');
INSERT INTO employees (dept_id, first_name, last_name, email, job_title) VALUES (4, 'Alice', 'Wonder', 'alice.w@corp.com', 'HR Specialist');

INSERT INTO projects (owner_id, title, status, budget_allocated) VALUES (1, 'Cloud Migration', 'IN_PROGRESS', 500000.00);
INSERT INTO projects (owner_id, title, status, budget_allocated) VALUES (3, 'AI Research', 'PLANNED', 1000000.00);
INSERT INTO projects (owner_id, title, status, budget_allocated) VALUES (4, 'Q4 Sales Drive', 'ACTIVE', 200000.00);

INSERT INTO tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 1, 'Refactor Auth', 40);
INSERT INTO tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Setup K8s', 80);
INSERT INTO tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (2, 3, 'Model Training', 160);

INSERT INTO task_comments (task_id, commenter_id, content) VALUES (1, 2, 'Looks good to merge');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (2, 1, 'Waiting on infrastructure credentials');

INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 2, 'Contributor');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (2, 3, 'Lead');

ALTER TABLE departments ADD COLUMN internal_note TEXT;
ALTER TABLE employees ADD COLUMN start_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;

UPDATE departments SET internal_note = 'Primary site' WHERE dept_id = 1;
UPDATE employees SET start_time = CURRENT_TIMESTAMP WHERE emp_id = 1;
UPDATE projects SET completion_percentage = 50 WHERE project_id = 1;
UPDATE tasks SET severity = 'HIGH' WHERE task_id = 1;
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 1;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 1;

INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building E', 1100000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, job_title) VALUES (5, 'Eve', 'User', 'eve.user@corp.com', 'Analyst');
INSERT INTO projects (owner_id, title, status, budget_allocated) VALUES (6, 'Efficiency Audit', 'PLANNED', 50000.00);
INSERT INTO tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (4, 6, 'Review Logs', 10);
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (4, 6, 'Log file missing');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (4, 6, 'Lead');

ALTER TABLE departments ADD COLUMN last_audit DATE;
ALTER TABLE employees ADD COLUMN last_access_log TIMESTAMP;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN allocation_pct INTEGER;

UPDATE departments SET last_audit = CURRENT_DATE WHERE dept_id = 1;
UPDATE employees SET last_access_log = CURRENT_TIMESTAMP WHERE emp_id = 1;
UPDATE projects SET audit_trail = 'Created by Admin' WHERE project_id = 1;
UPDATE tasks SET dependency_task_id = 1 WHERE task_id = 2;
UPDATE task_comments SET edit_count = 1 WHERE comment_id = 1;
UPDATE project_assignments SET allocation_pct = 100 WHERE assignment_id = 1;

GRANT manager_role TO analyst_user;