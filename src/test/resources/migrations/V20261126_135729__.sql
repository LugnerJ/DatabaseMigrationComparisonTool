DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_modified TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT manager_role TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 100000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 250000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Research', 'Building E', 750000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 92000.00, TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 60000.00, TRUE);
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana@company.com', 3, '2022-06-10', 75000.00, TRUE);
INSERT INTO employees VALUES (105, 'Edward', 'Norton', 'edward@company.com', 5, '2018-08-30', 98000.00, TRUE);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'ACTIVE');
INSERT INTO projects VALUES (2, 'Internal HR Portal', '2023-02-01', '2023-06-01', 103, 'COMPLETED');
INSERT INTO projects VALUES (3, 'Marketing Campaign 2024', '2023-09-01', '2024-03-01', 104, 'PLANNED');

INSERT INTO project_tasks VALUES (1, 1, 'Design Architecture', 1, 101, '2023-03-01');
INSERT INTO project_tasks VALUES (2, 1, 'Implement Database', 2, 102, '2023-05-01');
INSERT INTO project_tasks VALUES (3, 2, 'Create Employee Directory', 3, 103, '2023-04-15');

INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead Architect', 400);
INSERT INTO project_assignments VALUES (2, 1, 102, 'Database Engineer', 600);
INSERT INTO project_assignments VALUES (3, 2, 103, 'Product Manager', 200);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-02' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'MKT-03' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'SAL-04' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'RES-05' WHERE dept_id = 5;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;

UPDATE projects SET budget_limit = 100000.00 WHERE project_id = 1;
UPDATE projects SET budget_limit = 50000.00 WHERE project_id = 2;
UPDATE projects SET budget_limit = 75000.00 WHERE project_id = 3;

UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 120 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 3;

UPDATE project_assignments SET start_date = '2023-01-01' WHERE assignment_id = 1;
UPDATE project_assignments SET start_date = '2023-01-15' WHERE assignment_id = 2;
UPDATE project_assignments SET start_date = '2023-02-01' WHERE assignment_id = 3;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(10),
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(50)
);

INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('project_assignments', 'INSERT', 'admin');

CREATE TABLE system_config (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255)
);

INSERT INTO system_config VALUES ('VERSION', '1.0.0');
INSERT INTO system_config VALUES ('MAINTENANCE_MODE', 'FALSE');
INSERT INTO system_config VALUES ('DEFAULT_LANGUAGE', 'EN');
INSERT INTO system_config VALUES ('TIMEZONE', 'UTC');
INSERT INTO system_config VALUES ('LOG_LEVEL', 'INFO');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;

UPDATE departments SET department_head_id = 101 WHERE dept_id = 1;
UPDATE departments SET department_head_id = 103 WHERE dept_id = 2;
UPDATE departments SET department_head_id = 104 WHERE dept_id = 3;

UPDATE projects SET priority_level = 'HIGH' WHERE project_id = 1;
UPDATE projects SET priority_level = 'LOW' WHERE project_id = 2;
UPDATE projects SET priority_level = 'MEDIUM' WHERE project_id = 3;

UPDATE project_tasks SET status_code = 'OPEN' WHERE task_id = 1;
UPDATE project_tasks SET status_code = 'DONE' WHERE task_id = 2;
UPDATE project_tasks SET status_code = 'TODO' WHERE task_id = 3;

UPDATE project_assignments SET completion_date = NULL WHERE assignment_id = 1;
UPDATE project_assignments SET completion_date = '2023-06-01' WHERE assignment_id = 3;

CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    old_status VARCHAR(10),
    new_status VARCHAR(10),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO task_history (task_id, old_status, new_status) VALUES (1, 'TODO', 'OPEN');
INSERT INTO task_history (task_id, old_status, new_status) VALUES (2, 'OPEN', 'DONE');
INSERT INTO task_history (task_id, old_status, new_status) VALUES (3, 'TODO', 'TODO');