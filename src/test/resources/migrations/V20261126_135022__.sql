DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS worker_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);

CREATE USER worker_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT developer_role TO worker_user;

INSERT INTO departments VALUES (1, 'Engineering', 'ENG', CURRENT_TIMESTAMP, 500000);
INSERT INTO departments VALUES (2, 'Design', 'DSN', CURRENT_TIMESTAMP, 250000);

INSERT INTO employees VALUES (1, 'John', 'Doe', 'john@example.com', 1, '2022-01-01', 85000, TRUE);
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jane@example.com', 1, '2022-02-01', 92000, TRUE);
INSERT INTO employees VALUES (3, 'Alice', 'Brown', 'alice@example.com', 2, '2022-03-01', 75000, TRUE);

INSERT INTO projects VALUES (101, 'Migration Project', '2023-01-01', '2023-12-31', 1, 'IN_PROGRESS');
INSERT INTO projects VALUES (102, 'UI Refactor', '2023-06-01', '2023-09-01', 2, 'PLANNED');

INSERT INTO project_tasks VALUES (1, 101, 'Setup Database', 1, 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks VALUES (2, 101, 'Write Migrations', 1, 2, '2023-03-01 17:00:00');
INSERT INTO project_tasks VALUES (3, 102, 'Design Prototypes', 2, 3, '2023-07-01 17:00:00');

INSERT INTO project_assignments VALUES (1, 101, 1, 'Lead', 160);
INSERT INTO project_assignments VALUES (2, 101, 2, 'Support', 120);
INSERT INTO project_assignments VALUES (3, 102, 3, 'Lead', 200);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percent INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completed_date TIMESTAMP;

UPDATE projects SET progress_percent = 50 WHERE project_id = 101;
UPDATE projects SET progress_percent = 10 WHERE project_id = 102;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);

REVOKE ALL PRIVILEGES ON TABLE departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE project_tasks FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE project_assignments FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO worker_user;
GRANT SELECT ON employees TO worker_user;
GRANT SELECT ON projects TO worker_user;
GRANT SELECT ON project_tasks TO worker_user;
GRANT SELECT ON project_assignments TO worker_user;