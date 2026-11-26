DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS readiness_analytics;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(50),
    operation VARCHAR(10),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50)
);

CREATE TABLE readiness_analytics (
    id INTEGER PRIMARY KEY,
    drill_id INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON projects TO intern_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (1, 'John', 'Doe', 'john@company.com', 1, 80000, '2020-01-01', TRUE);
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jane@company.com', 1, 85000, '2019-05-15', TRUE);
INSERT INTO projects VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO tasks VALUES (501, 101, 'Database Setup', 1, 1, '2023-03-01 17:00:00');
INSERT INTO tasks VALUES (502, 101, 'API Design', 2, 2, '2023-04-01 17:00:00');
INSERT INTO task_comments VALUES (1001, 501, 'Setup complete', 1);
INSERT INTO project_assignments VALUES (9001, 101, 1, 'Lead');
INSERT INTO project_assignments VALUES (9002, 101, 2, 'Dev');
INSERT INTO audit_logs VALUES (1, 'tasks', 'INSERT', CURRENT_TIMESTAMP, 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN raw_data TEXT;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE projects SET manager_id = 1 WHERE project_id = 101;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 501;
UPDATE tasks SET estimated_hours = 60 WHERE task_id = 502;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 2;
UPDATE employees SET birth_date = '1990-01-01' WHERE emp_id = 1;
UPDATE employees SET birth_date = '1992-05-05' WHERE emp_id = 2;
UPDATE projects SET priority_level = 1 WHERE project_id = 101;
UPDATE tasks SET status = 'Pending' WHERE task_id = 501;
UPDATE tasks SET status = 'Completed' WHERE task_id = 502;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO intern_user;