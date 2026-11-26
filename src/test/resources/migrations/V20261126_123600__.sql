DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name TEXT,
    due_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    action_type TEXT,
    table_name TEXT,
    performed_by TEXT,
    execution_time TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name TEXT
);

INSERT INTO departments VALUES (1, 'Engineering', 500000, 'Building A');
INSERT INTO departments VALUES (2, 'Sales', 200000, 'Building B');
INSERT INTO departments VALUES (3, 'HR', 100000, 'Building C');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 85000, 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 70000, 1);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-20', 65000, 2);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'active');
INSERT INTO projects VALUES (2, 'Market Expansion', '2023-05-01', '2024-05-01', 'pending');

INSERT INTO project_milestones VALUES (10, 1, 'Phase 1 Core', '2023-04-01');
INSERT INTO project_milestones VALUES (11, 1, 'Phase 2 UI', '2023-08-01');

INSERT INTO project_tasks VALUES (1001, 10, 'Setup Database', 1, 101);
INSERT INTO project_tasks VALUES (1002, 10, 'Define Schema', 1, 102);

INSERT INTO task_comments VALUES (1, 1001, 'Database setup complete', '2023-02-01 10:00:00');
INSERT INTO task_comments VALUES (2, 1002, 'Schema finalized', '2023-02-05 12:00:00');

INSERT INTO audit_logs VALUES (1, 'INSERT', 'projects', 'admin', '2023-01-01 09:00:00');
INSERT INTO audit_logs VALUES (2, 'INSERT', 'employees', 'admin', '2020-01-10 08:00:00');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, task_comments TO manager_role;
GRANT manager_role TO analyst_user;

ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_milestones ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_person TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level TEXT;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

UPDATE departments SET contact_person = 'Manager 1' WHERE dept_id = 1;
UPDATE departments SET contact_person = 'Manager 2' WHERE dept_id = 2;
UPDATE departments SET contact_person = 'Manager 3' WHERE dept_id = 3;

UPDATE projects SET priority_level = 'High' WHERE status = 'active';
UPDATE projects SET priority_level = 'Medium' WHERE status = 'pending';

UPDATE project_tasks SET estimated_hours = 40, actual_hours = 35 WHERE task_id = 1001;
UPDATE project_tasks SET estimated_hours = 20, actual_hours = 20 WHERE task_id = 1002;

UPDATE employees SET manager_id = 101 WHERE dept_id = 1 AND emp_id != 101;
UPDATE employees SET performance_rating = 5 WHERE emp_id = 101;
UPDATE employees SET performance_rating = 4 WHERE emp_id = 102;
UPDATE employees SET performance_rating = 3 WHERE emp_id = 103;

UPDATE audit_logs SET severity_level = 'Low' WHERE action_type = 'INSERT';

UPDATE task_comments SET author_id = 101 WHERE comment_id = 1;
UPDATE task_comments SET author_id = 102 WHERE comment_id = 2;

UPDATE project_milestones SET is_completed = TRUE WHERE milestone_id = 10;

UPDATE project_assignments SET start_date = '2023-01-01' WHERE assignment_id = 1;

ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME TO business_projects;
ALTER TABLE business_projects RENAME COLUMN title TO project_name;
ALTER TABLE departments RENAME COLUMN location TO building_address;
ALTER TABLE project_tasks RENAME COLUMN task_description TO details;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE audit_logs RENAME COLUMN log_id TO entry_id;
ALTER TABLE project_assignments RENAME COLUMN role_name TO job_function;
ALTER TABLE project_milestones RENAME COLUMN milestone_name TO phase_title;
ALTER TABLE employees RENAME TO staff_members;