DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE,
    status VARCHAR(20)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_name VARCHAR(50),
    hours_worked REAL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    user_name VARCHAR(50),
    occured_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, NOW());
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, NOW());
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, NOW());

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, 85000, '2020-01-15', 'Active');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, 95000, '2019-03-22', 'Active');
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bbrown@corp.com', 2, 70000, '2021-06-10', 'Active');

INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 102, 1, 150000.00);
INSERT INTO projects VALUES (502, 'Brand Overhaul', '2023-02-01', '2023-09-01', 103, 2, 80000.00);

INSERT INTO project_tasks VALUES (1001, 501, 'Setup Servers', 101, '2023-03-01', TRUE);
INSERT INTO project_tasks VALUES (1002, 501, 'Data Migration', 102, '2023-06-01', FALSE);
INSERT INTO project_tasks VALUES (1003, 502, 'Logo Design', 103, '2023-04-01', TRUE);

INSERT INTO project_assignments VALUES (1, 101, 501, 'Lead Developer', 120.5);
INSERT INTO project_assignments VALUES (2, 102, 501, 'Architect', 80.0);
INSERT INTO project_assignments VALUES (3, 103, 502, 'Manager', 40.0);

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE audit_logs ALTER COLUMN occured_at SET DEFAULT CURRENT_TIMESTAMP;

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'In Progress' WHERE status IS NULL;
UPDATE project_tasks SET estimated_hours = 40 WHERE estimated_hours IS NULL;
UPDATE departments SET contact_email = 'hr@corp.com' WHERE dept_id = 3;
UPDATE project_assignments SET start_date = CURRENT_DATE WHERE start_date IS NULL;

INSERT INTO audit_logs (event_type, table_name, user_name, details, severity_level) 
VALUES ('INIT', 'All', 'admin', 'System setup complete', 'INFO');
INSERT INTO audit_logs (event_type, table_name, user_name, details, severity_level) 
VALUES ('UPDATE', 'employees', 'admin', 'Salary adjustments applied', 'INFO');
INSERT INTO audit_logs (event_type, table_name, user_name, details, severity_level) 
VALUES ('CONFIG', 'projects', 'admin', 'Default statuses applied', 'LOW');
INSERT INTO audit_logs (event_type, table_name, user_name, details, severity_level) 
VALUES ('GRANT', 'security', 'admin', 'User permissions updated', 'HIGH');
INSERT INTO audit_logs (event_type, table_name, user_name, details, severity_level) 
VALUES ('CREATE', 'tables', 'admin', 'Database schema initialized', 'INFO');