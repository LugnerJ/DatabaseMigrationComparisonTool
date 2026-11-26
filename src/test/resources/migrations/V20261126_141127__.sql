DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_status_history;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER
);
CREATE TABLE project_status_history (
    history_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    status_code VARCHAR(20),
    updated_at TIMESTAMP,
    remarks TEXT
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    hours_estimated NUMERIC(10, 2),
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assigned_date DATE
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_status_history TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_status_history TO data_analyst_user;
GRANT SELECT ON employee_tasks TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
INSERT INTO departments VALUES (1, 'Engineering', 'US-NY-01', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'US-CA-02', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (1, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, TRUE);
INSERT INTO employees VALUES (2, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00, TRUE);
INSERT INTO projects VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects VALUES (102, 'Brand Refresh', '2023-06-01', '2023-09-01', 2, 2);
INSERT INTO employee_tasks VALUES (1, 1, 101, 'Configure VPC', 40.5, FALSE);
INSERT INTO employee_tasks VALUES (2, 2, 101, 'Database Migration', 80.0, FALSE);
INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead Architect', '2023-01-02');
INSERT INTO project_assignments VALUES (2, 2, 101, 'Backend Engineer', '2023-01-02');
INSERT INTO project_status_history VALUES (1, 101, 'INIT', '2023-01-01 09:00:00', 'Project started');
INSERT INTO project_status_history VALUES (2, 101, 'IN_PROG', '2023-02-01 10:00:00', 'Migrations underway');
INSERT INTO project_status_history VALUES (3, 102, 'INIT', '2023-06-01 08:00:00', 'Design phase');
INSERT INTO project_status_history VALUES (4, 102, 'IN_PROG', '2023-07-01 08:00:00', 'Marketing materials');
INSERT INTO project_status_history VALUES (5, 101, 'IN_PROG', '2023-03-01 08:00:00', 'Refactoring code');
INSERT INTO project_status_history VALUES (6, 101, 'IN_PROG', '2023-04-01 08:00:00', 'Testing phase');
INSERT INTO project_status_history VALUES (7, 101, 'IN_PROG', '2023-05-01 08:00:00', 'Security audit');
INSERT INTO project_status_history VALUES (8, 101, 'IN_PROG', '2023-06-01 08:00:00', 'Finalizing documentation');
INSERT INTO project_status_history VALUES (9, 102, 'IN_PROG', '2023-08-01 08:00:00', 'Reviewing drafts');
INSERT INTO project_status_history VALUES (10, 102, 'IN_PROG', '2023-08-15 08:00:00', 'Client approval pending');