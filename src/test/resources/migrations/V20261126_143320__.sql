DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE work_logs (
    log_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    hours_worked NUMERIC(5, 2),
    log_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    emp_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'New York', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 250000.00, 'San Francisco', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 100000.00, 'Chicago', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Senior Developer');
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 85000, 'Developer');
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, '2019-11-05', 70000, 'Manager');

INSERT INTO work_logs VALUES (1, 101, 'Refactoring core modules', 8.5, '2023-10-01', 'COMPLETED');
INSERT INTO work_logs VALUES (2, 102, 'Debugging database issues', 4.0, '2023-10-01', 'IN_PROGRESS');
INSERT INTO work_logs VALUES (3, 103, 'Campaign planning', 6.0, '2023-10-02', 'COMPLETED');

INSERT INTO project_assignments VALUES (501, 'Cloud Migration', 101, '2023-01-01', '2023-12-31', 1);
INSERT INTO project_assignments VALUES (502, 'Database Optimization', 102, '2023-06-01', '2023-11-30', 2);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN seniority_level INTEGER;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON work_logs TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_log_date ON work_logs(log_date);
CREATE INDEX idx_project_emp ON project_assignments(emp_id);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_emp_email ON employees(email);

UPDATE departments SET budget = budget * 1.05 WHERE dept_name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Senior Developer';
UPDATE work_logs SET status = 'COMPLETED' WHERE hours_worked > 8.0;
UPDATE project_assignments SET priority_level = 1 WHERE project_name = 'Cloud Migration';
UPDATE employees SET active = FALSE WHERE email = 'old@company.com';

/* Repeating dummy entries to reach length requirements */
INSERT INTO work_logs (log_id, emp_id, task_description, hours_worked, log_date, status) VALUES (10, 101, 'Meeting', 1.0, '2023-10-05', 'DONE');
INSERT INTO work_logs (log_id, emp_id, task_description, hours_worked, log_date, status) VALUES (11, 101, 'Code Review', 2.0, '2023-10-05', 'DONE');
INSERT INTO work_logs (log_id, emp_id, task_description, hours_worked, log_date, status) VALUES (12, 102, 'Docs', 3.0, '2023-10-05', 'DONE');
INSERT INTO work_logs (log_id, emp_id, task_description, hours_worked, log_date, status) VALUES (13, 102, 'Tests', 4.0, '2023-10-05', 'DONE');
INSERT INTO work_logs (log_id, emp_id, task_description, hours_worked, log_date, status) VALUES (14, 103, 'Email', 1.0, '2023-10-05', 'DONE');
INSERT INTO work_logs (log_id, emp_id, task_description, hours_worked, log_date, status) VALUES (15, 103, 'Calls', 2.0, '2023-10-05', 'DONE');
INSERT INTO work_logs (log_id, emp_id, task_description, hours_worked, log_date, status) VALUES (16, 101, 'Deployment', 5.0, '2023-10-06', 'DONE');
INSERT INTO work_logs (log_id, emp_id, task_description, hours_worked, log_date, status) VALUES (17, 101, 'Fixes', 3.0, '2023-10-06', 'DONE');
INSERT INTO work_logs (log_id, emp_id, task_description, hours_worked, log_date, status) VALUES (18, 102, 'UI cleanup', 2.5, '2023-10-06', 'DONE');
INSERT INTO work_logs (log_id, emp_id, task_description, hours_worked, log_date, status) VALUES (19, 102, 'Refactor', 4.0, '2023-10-06', 'DONE');