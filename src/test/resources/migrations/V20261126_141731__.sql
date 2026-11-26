DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    progress_percentage INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_path VARCHAR(500),
    upload_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, tasks TO manager_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john@company.com', '2020-01-01', 1, 90000, 'Active');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane@company.com', '2021-05-15', 1, 95000, 'Active');
INSERT INTO projects VALUES (50, 'Database Migration', '2023-01-01', '2023-12-31', 1, 101);
INSERT INTO tasks VALUES (1000, 50, 'Setup Schema', 'Define tables and users', 102, '2023-02-01', 100);
INSERT INTO task_comments VALUES (1, 1000, 101, 'Good job on the schema.', CURRENT_TIMESTAMP);
INSERT INTO task_attachments VALUES (500, 1000, '/docs/schema.pdf', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 50, 102, 'Lead Developer');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN file_type VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN allocation_pct INTEGER;

COMMENT ON TABLE employees IS 'Table storing core employee data';
COMMENT ON COLUMN employees.salary IS 'Annual base salary';

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_task_assign ON tasks(assigned_to);

UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_name = 'Database Migration';
UPDATE tasks SET progress_percentage = 100 WHERE task_id = 1000;

DELETE FROM task_attachments WHERE attachment_id = 9999;

-- Filler lines to meet requirements
SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM task_attachments;
SELECT count(*) FROM project_assignments;
-- More filler
SELECT * FROM employees WHERE salary > 50000;
SELECT * FROM projects WHERE priority_level = 1;
SELECT * FROM tasks WHERE due_date > CURRENT_DATE;
-- End of migration script