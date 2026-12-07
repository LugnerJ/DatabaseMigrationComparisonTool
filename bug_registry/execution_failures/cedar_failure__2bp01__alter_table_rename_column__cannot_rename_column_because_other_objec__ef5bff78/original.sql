DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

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
    priority_level INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(50),
    details TEXT
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 100000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00, 'Lead Engineer');
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 75000.00, 'Software Developer');
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, '2019-07-10', 65000.00, 'Marketing Lead');

INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects VALUES (502, 'Brand Refresh', '2023-06-01', '2023-09-01', 2, 'Planning');

INSERT INTO project_tasks VALUES (1001, 501, 'Infrastructure audit', 101, '2023-02-01', 40);
INSERT INTO project_tasks VALUES (1002, 501, 'Database refactoring', 102, '2023-03-15', 120);
INSERT INTO project_tasks VALUES (1003, 502, 'Logo design', 103, '2023-07-01', 80);

INSERT INTO project_assignments VALUES (9001, 501, 101, 'Manager', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (9002, 501, 102, 'Contributor', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (9003, 502, 103, 'Manager', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'Pending';
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE system_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE system_logs ADD COLUMN ip_address VARCHAR(45);

INSERT INTO system_logs (event_type, user_name, details, severity_level, ip_address) VALUES ('TABLE_CREATION', 'admin', 'Completed initialization of all tables', 1, '127.0.0.1');
INSERT INTO system_logs (event_type, user_name, details, severity_level, ip_address) VALUES ('USER_CREATION', 'admin', 'Initialized manager_user and analyst_user', 1, '127.0.0.1');
INSERT INTO system_logs (event_type, user_name, details, severity_level, ip_address) VALUES ('DATA_LOAD', 'admin', 'Populated initial department and employee data', 2, '127.0.0.1');

CREATE VIEW active_projects AS SELECT * FROM projects WHERE status = 'In Progress';
CREATE VIEW engineering_staff AS SELECT * FROM employees WHERE dept_id = 1;

UPDATE projects SET budget_estimate = 150000.00 WHERE project_id = 501;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 502;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;

ALTER TABLE employees RENAME COLUMN middle_name TO middle_initial;
ALTER TABLE projects RENAME COLUMN client_name TO client_contact;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO total_hours;

COMMIT;