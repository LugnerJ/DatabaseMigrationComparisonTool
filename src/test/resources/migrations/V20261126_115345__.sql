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
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    status VARCHAR(20),
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commenter_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    performed_by VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT ON audit_logs TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON tasks TO intern_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, '2023-01-01', TRUE);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, '2023-01-01', TRUE);
INSERT INTO departments VALUES (3, 'Sales', 'Building C', 250000.00, '2023-01-01', TRUE);
INSERT INTO departments VALUES (4, 'Marketing', 'Building D', 150000.00, '2023-01-01', TRUE);
INSERT INTO departments VALUES (5, 'Legal', 'Building E', 300000.00, '2023-01-01', TRUE);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@company.com', 1, '2022-05-15', 85000.00, 'Lead Dev');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 1, '2022-06-20', 82000.00, 'Sr Dev');
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bob.brown@company.com', 2, '2023-01-10', 60000.00, 'HR Spec');
INSERT INTO employees VALUES (104, 'Alice', 'White', 'alice.white@company.com', 3, '2023-02-15', 70000.00, 'Sales Lead');
INSERT INTO employees VALUES (105, 'Charlie', 'Black', 'charlie.black@company.com', 4, '2023-03-01', 65000.00, 'Marketing');

INSERT INTO projects VALUES (1, 'Database Migration', '2023-04-01', '2023-12-31', 1);
INSERT INTO projects VALUES (2, 'Cloud Integration', '2023-05-01', '2023-11-30', 2);
INSERT INTO projects VALUES (3, 'UI Refresh', '2023-06-01', '2023-10-15', 3);
INSERT INTO projects VALUES (4, 'Security Audit', '2023-07-01', '2023-09-30', 1);
INSERT INTO projects VALUES (5, 'Data Warehouse', '2023-08-01', '2024-01-30', 2);

INSERT INTO tasks VALUES (1001, 1, 101, 'Refactor schemas', 'In Progress', '2023-08-15');
INSERT INTO tasks VALUES (1002, 1, 102, 'Clean data', 'Pending', '2023-09-01');
INSERT INTO tasks VALUES (1003, 2, 101, 'Connect API', 'Open', '2023-09-15');
INSERT INTO tasks VALUES (1004, 3, 102, 'Review CSS', 'Open', '2023-10-01');
INSERT INTO tasks VALUES (1005, 4, 101, 'Run pentest', 'Open', '2023-09-20');

INSERT INTO task_comments VALUES (1, 1001, 'Starting refactor', 'John Doe', '2023-08-01 09:00:00');
INSERT INTO task_comments VALUES (2, 1001, 'Blocked by dependencies', 'John Doe', '2023-08-02 10:00:00');
INSERT INTO task_comments VALUES (3, 1002, 'Waiting for source', 'Jane Smith', '2023-08-05 11:00:00');
INSERT INTO task_comments VALUES (4, 1003, 'API docs received', 'John Doe', '2023-08-10 12:00:00');
INSERT INTO task_comments VALUES (5, 1004, 'Need assets', 'Jane Smith', '2023-08-12 13:00:00');

INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead');
INSERT INTO project_assignments VALUES (2, 1, 102, 'Developer');
INSERT INTO project_assignments VALUES (3, 2, 101, 'Lead');
INSERT INTO project_assignments VALUES (4, 3, 102, 'Lead');
INSERT INTO project_assignments VALUES (5, 4, 101, 'Security Specialist');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN priority VARCHAR(10);

UPDATE employees SET phone_number = '555-0101', address = '123 Maple St' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak Ave' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103', address = '789 Pine Rd' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104', address = '101 Elm Blvd' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105', address = '202 Cedar Ln' WHERE emp_id = 105;

UPDATE projects SET client_name = 'Acme Corp', budget_total = 100000.00 WHERE project_id = 1;
UPDATE projects SET client_name = 'Globex', budget_total = 200000.00 WHERE project_id = 2;
UPDATE projects SET client_name = 'Soylent', budget_total = 50000.00 WHERE project_id = 3;
UPDATE projects SET client_name = 'Initech', budget_total = 150000.00 WHERE project_id = 4;
UPDATE projects SET client_name = 'Umbrella', budget_total = 500000.00 WHERE project_id = 5;

UPDATE tasks SET priority = 'High' WHERE task_id = 1001;
UPDATE tasks SET priority = 'Medium' WHERE task_id = 1002;
UPDATE tasks SET priority = 'Low' WHERE task_id = 1003;
UPDATE tasks SET priority = 'High' WHERE task_id = 1004;
UPDATE tasks SET priority = 'Critical' WHERE task_id = 1005;

INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'departments', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'employees', 101, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'projects', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'employees', 101, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'projects', 5, 'admin');

COMMENT ON TABLE employees IS 'Company employee roster';
COMMENT ON TABLE projects IS 'Active company projects';
COMMENT ON TABLE tasks IS 'Task management table';
COMMENT ON TABLE departments IS 'Company departments';
COMMENT ON TABLE audit_logs IS 'Application audit trail';

SELECT * FROM employees WHERE salary > 75000;
SELECT * FROM projects WHERE priority_level = 1;
SELECT * FROM tasks WHERE status = 'Open';
SELECT * FROM departments WHERE budget > 200000;
SELECT * FROM task_comments WHERE commenter_name LIKE 'John%';
SELECT e.first_name, e.last_name, d.dept_name FROM employees e JOIN departments d ON e.dept_id = d.dept_id;
SELECT p.project_name, t.task_description FROM projects p JOIN tasks t ON p.project_id = t.project_id;
SELECT t.task_description, c.comment_text FROM tasks t JOIN task_comments c ON t.task_id = c.task_id;
SELECT e.first_name, pa.role_assigned FROM employees e JOIN project_assignments pa ON e.emp_id = pa.emp_id;
SELECT dept_name, budget FROM departments ORDER BY budget DESC;