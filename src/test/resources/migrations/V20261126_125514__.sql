DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS project_manager_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_department INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100),
    details TEXT
);

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT ON project_assignments TO project_manager_user;

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'US-CA', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'US-TX', 100000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 1, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 92000.00, 1, TRUE);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', '2021-07-10', 78000.00, 2, TRUE);

INSERT INTO projects VALUES (10, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects VALUES (11, 'Q4 Campaign', '2023-09-01', '2023-11-30', 2, 2);

INSERT INTO project_tasks VALUES (1001, 10, 'Setup AWS environment', 40, 'COMPLETED');
INSERT INTO project_tasks VALUES (1002, 10, 'Migrate databases', 120, 'IN_PROGRESS');
INSERT INTO project_tasks VALUES (1003, 11, 'Create ad copies', 20, 'NOT_STARTED');

INSERT INTO project_assignments VALUES (5001, 101, 1001, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (5002, 102, 1002, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (5003, 103, 1003, CURRENT_TIMESTAMP);

INSERT INTO audit_logs (event_type, user_name, details) VALUES ('TABLE_CREATED', 'admin', 'Created table departments');
INSERT INTO audit_logs (event_type, user_name, details) VALUES ('TABLE_CREATED', 'admin', 'Created table employees');
INSERT INTO audit_logs (event_type, user_name, details) VALUES ('TABLE_CREATED', 'admin', 'Created table projects');
INSERT INTO audit_logs (event_type, user_name, details) VALUES ('TABLE_CREATED', 'admin', 'Created table project_tasks');
INSERT INTO audit_logs (event_type, user_name, details) VALUES ('TABLE_CREATED', 'admin', 'Created table project_assignments');
INSERT INTO audit_logs (event_type, user_name, details) VALUES ('USER_CREATED', 'admin', 'Created data_analyst_user');
INSERT INTO audit_logs (event_type, user_name, details) VALUES ('USER_CREATED', 'admin', 'Created project_manager_user');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);

-- Extended dummy updates for schema depth
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;
UPDATE projects SET status = 'ACTIVE' WHERE project_id = 10;
UPDATE projects SET status = 'PLANNING' WHERE project_id = 11;
UPDATE departments SET contact_email = 'eng@corp.com' WHERE department_id = 1;
UPDATE departments SET contact_email = 'mkt@corp.com' WHERE department_id = 2;
UPDATE departments SET contact_email = 'hr@corp.com' WHERE department_id = 3;
UPDATE project_tasks SET priority = 'HIGH' WHERE task_id = 1001;
UPDATE project_tasks SET priority = 'MEDIUM' WHERE task_id = 1002;
UPDATE project_tasks SET priority = 'LOW' WHERE task_id = 1003;

-- Verification entries
INSERT INTO audit_logs (event_type, user_name, details) VALUES ('SCHEMA_UPDATED', 'admin', 'Added columns to employees');
INSERT INTO audit_logs (event_type, user_name, details) VALUES ('SCHEMA_UPDATED', 'admin', 'Added columns to projects');
INSERT INTO audit_logs (event_type, user_name, details) VALUES ('SCHEMA_UPDATED', 'admin', 'Added columns to departments');
INSERT INTO audit_logs (event_type, user_name, details) VALUES ('SCHEMA_UPDATED', 'admin', 'Added columns to project_tasks');
INSERT INTO audit_logs (event_type, user_name, details) VALUES ('DATA_MIGRATED', 'admin', 'Updated phone numbers and statuses');