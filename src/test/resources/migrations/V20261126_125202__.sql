DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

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
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(100),
    task_description TEXT,
    status VARCHAR(20) DEFAULT 'OPEN'
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 300000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 78000.00);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 72000.00);

INSERT INTO projects VALUES (1, 'Alpha Portal', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects VALUES (2, 'Beta Mobile', '2023-06-01', '2024-06-01', 2);

INSERT INTO project_tasks VALUES (1, 1, 'Database Schema', 'Design the relational schema', 'COMPLETED');
INSERT INTO project_tasks VALUES (2, 1, 'Backend API', 'Implement REST endpoints', 'IN_PROGRESS');
INSERT INTO project_tasks VALUES (3, 2, 'Mobile UI', 'Develop React Native screens', 'OPEN');

INSERT INTO project_assignments VALUES (1, 101, 1, '2023-01-10', 'Lead Engineer');
INSERT INTO project_assignments VALUES (2, 102, 1, '2023-02-01', 'Backend Developer');
INSERT INTO project_assignments VALUES (3, 103, 2, '2023-06-15', 'UI Designer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_role_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);

INSERT INTO departments (dept_id, dept_name, internal_code) VALUES (4, 'Human Resources', 'HR-01');
INSERT INTO departments (dept_id, dept_name, internal_code) VALUES (5, 'Sales', 'SL-01');

UPDATE employees SET middle_name = 'Jane' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'Lee' WHERE emp_id = 102;
UPDATE employees SET active_status = FALSE WHERE emp_id = 103;

INSERT INTO projects (proj_id, project_name, total_budget) VALUES (3, 'Gamma Data', 1000000.00);
INSERT INTO projects (proj_id, project_name, total_budget) VALUES (4, 'Delta Cloud', 2000000.00);

UPDATE project_tasks SET estimated_hours = 40, actual_hours = 35 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 120, actual_hours = 110 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 80, actual_hours = 0 WHERE task_id = 3;

INSERT INTO project_assignments (assignment_id, emp_id, proj_id, hourly_rate) VALUES (4, 101, 3, 150.00);
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, hourly_rate) VALUES (5, 102, 4, 120.00);

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15, 2);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(250);
ALTER TABLE departments ALTER COLUMN location TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(250);
ALTER TABLE project_assignments ALTER COLUMN role_description TYPE VARCHAR(500);

INSERT INTO departments (dept_id, dept_name, internal_code) VALUES (6, 'Operations', 'OP-01');
INSERT INTO departments (dept_id, dept_name, internal_code) VALUES (7, 'Legal', 'LG-01');
INSERT INTO departments (dept_id, dept_name, internal_code) VALUES (8, 'Finance', 'FN-01');

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET total_budget = total_budget * 1.10 WHERE priority_level = 1;

INSERT INTO project_tasks (task_id, proj_id, task_name, estimated_hours) VALUES (4, 3, 'Initial Audit', 20);
INSERT INTO project_tasks (task_id, proj_id, task_name, estimated_hours) VALUES (5, 4, 'Cloud Migration', 200);

INSERT INTO project_assignments (assignment_id, emp_id, proj_id, hourly_rate) VALUES (6, 103, 3, 110.00);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;

UPDATE projects SET client_name = 'ACME Corp', security_level = 'HIGH' WHERE proj_id = 1;
UPDATE projects SET client_name = 'Globex', security_level = 'MEDIUM' WHERE proj_id = 2;
UPDATE projects SET client_name = 'Soylent', security_level = 'LOW' WHERE proj_id = 3;
UPDATE projects SET client_name = 'Initech', security_level = 'HIGH' WHERE proj_id = 4;

DELETE FROM project_tasks WHERE task_id > 5;
DELETE FROM project_assignments WHERE assignment_id > 6;

GRANT INSERT, DELETE ON projects TO manager_user;
GRANT INSERT, DELETE ON employees TO manager_user;

CREATE TABLE audit_logs (log_id SERIAL PRIMARY KEY, action_text TEXT, log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
GRANT ALL ON audit_logs TO manager_user