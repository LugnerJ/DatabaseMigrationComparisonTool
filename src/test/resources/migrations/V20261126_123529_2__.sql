DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary_level INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    assigned_to INTEGER REFERENCES employees(id),
    description TEXT,
    priority SMALLINT,
    status VARCHAR(50),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    content TEXT,
    author_id INTEGER REFERENCES employees(id),
    posted_at TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    affected_table VARCHAR(50),
    recorded_at TIMESTAMP,
    user_context VARCHAR(100)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON audit_logs TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT manager_role TO analyst_user;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 'NYC');
INSERT INTO departments (name, budget, location_code) VALUES ('Sales', 250000.00, 'SF');
INSERT INTO departments (name, budget, location_code) VALUES ('HR', 100000.00, 'CHI');
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 300000.00, 'SEA');

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary_level) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 5);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary_level) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2019-03-22', 4);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary_level) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', 1, '2021-06-01', 3);

INSERT INTO tasks (assigned_to, description, priority, status, due_date) VALUES (1, 'Develop API architecture', 1, 'In Progress', '2024-12-31');
INSERT INTO tasks (assigned_to, description, priority, status, due_date) VALUES (2, 'Generate Q4 report', 2, 'Pending', '2024-11-30');
INSERT INTO tasks (assigned_to, description, priority, status, due_date) VALUES (3, 'Refactor DB queries', 1, 'Not Started', '2024-12-15');

INSERT INTO audit_logs (event_type, affected_table, recorded_at, user_context) VALUES ('LOGIN', 'NONE', CURRENT_TIMESTAMP, 'SYSTEM');
INSERT INTO audit_logs (event_type, affected_table, recorded_at, user_context) VALUES ('INSERT', 'departments', CURRENT_TIMESTAMP, 'ADMIN');
INSERT INTO audit_logs (event_type, affected_table, recorded_at, user_context) VALUES ('UPDATE', 'employees', CURRENT_TIMESTAMP, 'MANAGER');

INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, is_active) VALUES (1, 'Alpha Migration', '2024-01-01', '2024-06-01', FALSE);
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, is_active) VALUES (2, 'Sales Growth', '2024-02-01', '2025-02-01', TRUE);
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, is_active) VALUES (3, 'Performance Tuning', '2024-07-01', '2024-12-31', TRUE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_address VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_allocation NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(10);

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE tasks SET estimated_hours = 20 WHERE id = 2;
UPDATE tasks SET estimated_hours = 30 WHERE id = 3;
UPDATE departments SET internal_code = 'ENG-01' WHERE id = 1;
UPDATE departments SET internal_code = 'SAL-02' WHERE id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE id = 3;
UPDATE departments SET internal_code = 'MKT-04' WHERE id = 4;
UPDATE audit_logs SET severity_level = 'LOW' WHERE id = 1;
UPDATE audit_logs SET severity_level = 'MEDIUM' WHERE id = 2;
UPDATE audit_logs SET severity_level = 'HIGH' WHERE id = 3;
UPDATE project_assignments SET phase_name = 'PLANNING' WHERE id = 1;
UPDATE project_assignments SET phase_name = 'EXECUTION' WHERE id = 2;
UPDATE project_assignments SET phase_name = 'TESTING' WHERE id = 3;
UPDATE task_comments SET visibility_mode = 'PUBLIC' WHERE id = 1;

INSERT INTO task_comments (task_id, content, author_id, posted_at, visibility_mode) VALUES (1, 'Check requirements', 1, CURRENT_TIMESTAMP, 'PRIVATE');
INSERT INTO task_comments (task_id, content, author_id, posted_at, visibility_mode) VALUES (2, 'Need data dump', 2, CURRENT_TIMESTAMP, 'PUBLIC');
INSERT INTO task_comments (task_id, content, author_id, posted_at, visibility_mode) VALUES (3, 'Reviewing indexes', 3, CURRENT_TIMESTAMP, 'PRIVATE');