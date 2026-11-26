DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    deadline DATE,
    priority_level INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    status VARCHAR(20),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    content TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

INSERT INTO departments (dept_id, dept_name, dept_code, budget) VALUES (1, 'Engineering', 'ENG', 500000);
INSERT INTO departments (dept_id, dept_name, dept_code, budget) VALUES (2, 'Design', 'DES', 200000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 90000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, 85000);
INSERT INTO projects (project_id, project_name, deadline, priority_level, dept_id) VALUES (1, 'Cloud Migration', '2025-12-31', 1, 1);
INSERT INTO tasks (task_id, project_id, title, description, status, assigned_to) VALUES (501, 1, 'Setup VPC', 'Configure network infrastructure', 'OPEN', 101);
INSERT INTO tasks (task_id, project_id, title, description, status, assigned_to) VALUES (502, 1, 'Auth Integration', 'Implement OAuth2', 'IN_PROGRESS', 101);
INSERT INTO task_comments (comment_id, task_id, content, author_id) VALUES (9001, 501, 'Starting VPC work.', 101);
INSERT INTO task_comments (comment_id, task_id, content, author_id) VALUES (9002, 502, 'Waiting for credentials.', 102);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1001, 1, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1002, 1, 102, 'Support Engineer');

UPDATE departments SET budget = budget + 10000 WHERE dept_code = 'ENG';
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;
UPDATE tasks SET status = 'DONE' WHERE task_id = 501;
UPDATE task_comments SET content = 'Completed VPC setup successfully.' WHERE comment_id = 9001;
UPDATE project_assignments SET is_lead = TRUE WHERE assignment_id = 1001;

INSERT INTO departments (dept_id, dept_name, dept_code, budget) VALUES (3, 'HR', 'HRM', 100000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, 70000);
INSERT INTO projects (project_id, project_name, deadline, priority_level, dept_id) VALUES (2, 'Office Re-org', '2025-06-01', 3, 3);
INSERT INTO tasks (task_id, project_id, title, description, status, assigned_to) VALUES (503, 2, 'Desk Allocation', 'Map desks to staff', 'OPEN', 103);
INSERT INTO task_comments (comment_id, task_id, content, author_id) VALUES (9003, 503, 'Needs more space.', 103);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1003, 2, 103, 'Coordinator');

UPDATE projects SET progress_percentage = 10 WHERE project_id = 2;
UPDATE tasks SET complexity_score = 5 WHERE task_id = 503;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;

ALTER TABLE departments ADD COLUMN location_city VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN estimated_hours INTEGER;

UPDATE departments SET location_city = 'New York' WHERE dept_id = 1;
UPDATE departments SET location_city = 'San Francisco' WHERE dept_id = 2;
UPDATE departments SET location_city = 'Chicago' WHERE dept_id = 3;
UPDATE tasks SET priority_label = 'HIGH' WHERE task_id = 501;
UPDATE tasks SET priority_label = 'MEDIUM' WHERE task_id = 502;
UPDATE tasks SET priority_label = 'LOW' WHERE task_id = 503;
UPDATE project_assignments SET estimated_hours = 120 WHERE assignment_id = 1001;
UPDATE project_assignments SET estimated_hours = 80 WHERE assignment_id = 1002;
UPDATE project_assignments SET estimated_hours = 40 WHERE assignment_id = 1003;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_affected VARCHAR(50)
);

INSERT INTO audit_log (event_type, table_affected) VALUES ('INSERT', 'departments');
INSERT INTO audit_log (event_type, table_affected) VALUES ('UPDATE', 'employees');
INSERT INTO audit_log (event_type, table_affected) VALUES ('UPDATE', 'projects');
INSERT INTO audit_log (event_type, table_affected) VALUES ('INSERT', 'tasks');
INSERT INTO audit_log (event_type, table_affected) VALUES ('INSERT', 'audit_log');