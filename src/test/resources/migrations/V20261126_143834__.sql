DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    comment_date TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(50),
    operation VARCHAR(10),
    changed_at TIMESTAMP,
    user_name VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT ON employees, projects TO intern_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (4, 'Sales', 'Building A', 300000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (5, 'IT Support', 'Building B', 150000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Lead Dev');
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 1, 85000, 'Dev');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 2, 75000, 'Analyst');
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2022-05-01', 3, 70000, 'Manager');
INSERT INTO employees VALUES (105, 'Evan', 'Wright', 'evan@company.com', '2023-01-10', 4, 65000, 'Sales Rep');

INSERT INTO projects VALUES (1, 'Database Migration', '2023-06-01', '2023-12-31', 101, 1, 'In Progress');
INSERT INTO projects VALUES (2, 'Marketing Audit', '2023-07-01', '2023-09-30', 104, 2, 'Planning');
INSERT INTO projects VALUES (3, 'Security Patching', '2023-08-01', '2023-11-30', 101, 1, 'Not Started');

INSERT INTO tasks VALUES (1, 1, 102, 'Analyze current schema', '2023-06-15', 20, 15);
INSERT INTO tasks VALUES (2, 1, 102, 'Write migration scripts', '2023-07-01', 40, 0);
INSERT INTO tasks VALUES (3, 2, 103, 'Compile marketing data', '2023-07-15', 30, 10);

INSERT INTO task_comments VALUES (1, 1, 101, 'Good progress on analysis', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (2, 3, 101, 'Security is priority', CURRENT_TIMESTAMP);

INSERT INTO audit_logs VALUES (1, 'tasks', 'INSERT', CURRENT_TIMESTAMP, 'system');
INSERT INTO audit_logs VALUES (2, 'employees', 'UPDATE', CURRENT_TIMESTAMP, 'admin');

INSERT INTO project_assignments VALUES (1, 1, 102, 'Developer', '2023-06-01');
INSERT INTO project_assignments VALUES (2, 2, 103, 'Analyst', '2023-07-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE audit_logs ADD COLUMN log_details TEXT;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;

UPDATE projects SET budget_estimate = 50000.00 WHERE proj_id = 1;
UPDATE projects SET budget_estimate = 25000.00 WHERE proj_id = 2;
UPDATE projects SET budget_estimate = 10000.00 WHERE proj_id = 3;

UPDATE tasks SET priority = 'High' WHERE task_id = 1;
UPDATE tasks SET priority = 'Medium' WHERE task_id = 2;
UPDATE tasks SET priority = 'Low' WHERE task_id = 3;

UPDATE departments SET contact_email = 'eng@company.com' WHERE dept_id = 1;
UPDATE departments SET contact_email = 'mark@company.com' WHERE dept_id = 2;
UPDATE departments SET contact_email = 'hr@company.com' WHERE dept_id = 3;

UPDATE employees SET supervisor_id = 101 WHERE emp_id = 102;
UPDATE employees SET supervisor_id = 101 WHERE emp_id = 103;

UPDATE departments SET head_of_dept = 101 WHERE dept_id = 1;
UPDATE departments SET head_of_dept = 104 WHERE dept_id = 3;

UPDATE task_comments SET is_flagged = TRUE WHERE comment_id = 2;

UPDATE project_assignments SET end_date = '2023-12-31' WHERE assignment_id = 1;
UPDATE project_assignments SET end_date = '2023-09-30' WHERE assignment_id = 2;

UPDATE audit_logs SET log_details = 'Initial migration schema creation' WHERE log_id = 1;
UPDATE audit_logs SET log_details = 'Updated employee salary information' WHERE log_id = 2;

INSERT INTO audit_logs VALUES (3, 'departments', 'UPDATE', CURRENT_TIMESTAMP, 'system', 'Updated dept head for engineering');
INSERT INTO audit_logs VALUES (4, 'employees', 'INSERT', CURRENT_TIMESTAMP, 'admin', 'Added new project lead');

INSERT INTO project_assignments VALUES (3, 3, 102, 'Support', '2023-08-01', '2023-11-30');

INSERT INTO tasks VALUES (4, 3, 101, 'Identify vulnerabilities', '2023-09-01', 50, 0, 'High');

INSERT INTO task_comments VALUES (3, 4, 102, 'Starting vulnerability scan', CURRENT_TIMESTAMP, FALSE);

UPDATE employees SET address = '123 Maple St' WHERE emp_id = 101;
UPDATE employees SET address = '456 Oak St' WHERE emp_id = 102;
UPDATE employees SET address = '789 Pine St' WHERE emp_id = 103;
UPDATE employees SET address = '321 Elm St' WHERE emp_id = 104;
UPDATE employees SET address = '654 Birch St' WHERE emp_id = 105;

INSERT INTO audit_logs VALUES (5, 'employees', 'UPDATE', CURRENT_TIMESTAMP, 'system', 'Updated address fields');

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM intern_user;
GRANT SELECT ON employees, projects, tasks TO intern_user;

CREATE VIEW active_projects AS SELECT * FROM projects WHERE status = 'In Progress';
CREATE VIEW high_priority_tasks AS SELECT * FROM tasks WHERE priority = 'High';
CREATE VIEW department_summary AS SELECT d.dept_name, count(e.emp_id) as emp_count FROM departments d LEFT JOIN employees e ON d.dept_id = e.dept_id GROUP BY d.dept_name;

COMMENT ON TABLE employees IS 'Primary employee record storage';
COMMENT ON TABLE projects IS 'Active and historical project tracking';
COMMENT ON TABLE tasks IS 'Individual task breakdown per project';

ALTER TABLE employees ADD CONSTRAINT email_check CHECK (email LIKE '%@%');
ALTER TABLE tasks ADD CONSTRAINT hours_check CHECK (estimated_hours > 0);
ALTER TABLE projects ADD CONSTRAINT date_order CHECK (end_date >= start_date);
ALTER TABLE departments ADD CONSTRAINT budget_positive CHECK (budget >= 0);
ALTER TABLE employees ADD CONSTRAINT salary_positive CHECK (salary > 0);