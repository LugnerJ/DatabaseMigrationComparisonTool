DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS db_user_alpha;
DROP ROLE IF EXISTS db_user_beta;

CREATE ROLE manager_role;
CREATE ROLE staff_role;

CREATE USER db_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO db_user_alpha;
GRANT staff_role TO db_user_beta;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    role_assigned VARCHAR(50)
);

INSERT INTO departments VALUES (1, 'Engineering', 'A1');
INSERT INTO departments VALUES (2, 'Sales', 'B2');
INSERT INTO departments VALUES (3, 'Human Resources', 'C3');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 78000);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 65000);

INSERT INTO projects VALUES (5001, 'Alpha Migration', '2023-01-01', '2023-12-31', 500000, 'Active');
INSERT INTO projects VALUES (5002, 'Beta Cloud', '2023-06-01', '2024-06-01', 750000, 'Planning');

INSERT INTO project_tasks VALUES (9001, 5001, 'Database Schema Setup', 1, '2023-02-01');
INSERT INTO project_tasks VALUES (9002, 5001, 'Data Integration', 2, '2023-03-15');
INSERT INTO project_tasks VALUES (9003, 5002, 'Cloud Architecture', 1, '2023-07-01');

INSERT INTO project_assignments VALUES (1, 101, 9001, 'Lead Architect');
INSERT INTO project_assignments VALUES (2, 102, 9001, 'Developer');
INSERT INTO project_assignments VALUES (3, 103, 9003, 'Consultant');

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO staff_role;
GRANT SELECT ON employees TO staff_role;
GRANT SELECT, UPDATE ON projects TO staff_role;
GRANT SELECT, UPDATE ON project_tasks TO staff_role;
GRANT SELECT ON project_assignments TO staff_role;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    user_name VARCHAR(50),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_config (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255)
);

CREATE TABLE backup_history (
    backup_id INTEGER PRIMARY KEY,
    backup_date TIMESTAMP,
    backup_status VARCHAR(20),
    file_path VARCHAR(255)
);

INSERT INTO system_config VALUES ('max_connections', '100');
INSERT INTO system_config VALUES ('maintenance_window', '02:00');
INSERT INTO system_config VALUES ('timeout_seconds', '30');

UPDATE projects SET client_name = 'Alpha Corp' WHERE project_id = 5001;
UPDATE projects SET client_name = 'Beta Inc' WHERE project_id = 5002;
UPDATE employees SET middle_name = 'J' WHERE emp_id = 101;
UPDATE employees SET office_phone = '555-0101' WHERE emp_id = 101;
UPDATE departments SET budget_limit = 1000000 WHERE dept_id = 1;
UPDATE departments SET floor_number = 3 WHERE dept_id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 9001;
UPDATE project_tasks SET actual_hours = 35 WHERE task_id = 9001;
UPDATE project_assignments SET performance_rating = 5 WHERE assignment_id = 1;

COMMIT;