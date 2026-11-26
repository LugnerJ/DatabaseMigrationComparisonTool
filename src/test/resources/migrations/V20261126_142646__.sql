DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    priority INTEGER,
    assigned_by INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    hours_allocated NUMERIC(6, 2)
);

CREATE TABLE company_meta (
    meta_key VARCHAR(50) PRIMARY KEY,
    meta_value TEXT,
    last_updated TIMESTAMP
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments VALUES (2, 'Sales', 'US-CA');
INSERT INTO departments VALUES (3, 'HR', 'US-TX');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 1, 95000.00, '2020-01-15');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 1, 92000.00, '2020-03-22');
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 2, 85000.00, '2021-06-10');

INSERT INTO projects VALUES (1001, 'Cloud Migration', 500000.00, '2023-01-01', '2024-01-01');
INSERT INTO projects VALUES (1002, 'Data Warehouse', 750000.00, '2023-05-01', '2025-05-01');

INSERT INTO project_tasks VALUES (5001, 1001, 'Refactor API Gateway', 1, 101);
INSERT INTO project_tasks VALUES (5002, 1001, 'Deploy Kubernetes Cluster', 2, 101);
INSERT INTO project_tasks VALUES (5003, 1002, 'Data Pipeline Ingestion', 1, 102);

INSERT INTO project_assignments VALUES (9001, 101, 1001, 120.5);
INSERT INTO project_assignments VALUES (9002, 102, 1001, 80.0);
INSERT INTO project_assignments VALUES (9003, 101, 1002, 200.0);

INSERT INTO company_meta VALUES ('FiscalYearStart', 'January', '2023-12-31 23:59:59');
INSERT INTO company_meta VALUES ('RegionCode', 'NorthAmerica', '2023-12-31 23:59:59');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE projects SET status = 'ACTIVE' WHERE proj_id = 1001;
UPDATE projects SET status = 'PLANNING' WHERE proj_id = 1002;
UPDATE departments SET cost_center = 'CC-100' WHERE dept_id = 1;
UPDATE departments SET cost_center = 'CC-200' WHERE dept_id = 2;
UPDATE departments SET cost_center = 'CC-300' WHERE dept_id = 3;

INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_by, estimated_hours) VALUES (5004, 1002, 'BI Report Creation', 3, 102, 40);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_by, estimated_hours) VALUES (5005, 1001, 'Unit Test Suite', 1, 101, 60);

ALTER TABLE employees RENAME COLUMN middle_name TO legal_middle_name;
ALTER TABLE projects RENAME COLUMN budget TO total_budget;

INSERT INTO company_meta VALUES ('SystemMode', 'PROD', '2024-01-01 00:00:01');
INSERT INTO company_meta VALUES ('MaxBatchSize', '500', '2024-01-01 00:00:01');

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE employees SET salary = salary * 1.03 WHERE dept_id = 2;

CREATE TABLE audit_log (
    log_id INTEGER PRIMARY KEY,
    event_name VARCHAR(100),
    event_time TIMESTAMP
);

INSERT INTO audit_log VALUES (1, 'Init migration', '2024-01-01 09:00:00');
INSERT INTO audit_log VALUES (2, 'Table creation complete', '2024-01-01 09:00:05');
INSERT INTO audit_log VALUES (3, 'Permissions assigned', '2024-01-01 09:00:10');

ALTER TABLE audit_log ADD COLUMN user_performed VARCHAR(50);

UPDATE audit_log SET user_performed = 'admin' WHERE log_id = 1;
UPDATE audit_log SET user_performed = 'admin' WHERE log_id = 2;
UPDATE audit_log SET user_performed = 'admin' WHERE log_id = 3;

INSERT INTO departments VALUES (4, 'Marketing', 'US-NY');
INSERT INTO departments VALUES (5, 'Legal', 'US-WA');

INSERT INTO employees VALUES (104, 'Eve', 'White', 4, 78000.00, '2022-11-20', 'Marie');
INSERT INTO employees VALUES (105, 'Frank', 'Green', 5, 110000.00, '2019-05-12', 'Alan');

INSERT INTO projects VALUES (1003, 'Branding Refresh', 150000.00, '2024-02-01', '2024-08-01', 'ACTIVE');
INSERT INTO projects VALUES (1004, 'Compliance Audit', 200000.00, '2024-03-01', '2024-09-01', 'PLANNING');

INSERT INTO project_assignments VALUES (9004, 104, 1003, 150.0);
INSERT INTO project_assignments VALUES (9005, 105, 1004, 300.0);

ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME TO employees;

INSERT INTO company_meta VALUES ('Version', '1.0.4', '2024-01-01 10:00:00');

UPDATE projects SET total_budget = total_budget * 1.1 WHERE proj_id = 1003;
UPDATE projects SET total_budget = total_budget * 1.1 WHERE proj_id = 1004;

INSERT INTO project_tasks VALUES (5006, 1003, 'Logo Redesign', 2, 104, 80);
INSERT INTO project_tasks VALUES (5007, 1004, 'Policy Review', 1, 105, 120);

ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO audit_log VALUES (4, 'Added marketing and legal', '2024-01-01 10:30:00', 'admin');
INSERT INTO audit_log VALUES (5, 'Update budget projections', '2024-01-01 10:35:00', 'admin');

GRANT INSERT, UPDATE ON audit_log TO dev_user;

CREATE TABLE configuration_settings (
    config_id INTEGER PRIMARY KEY,
    config_name VARCHAR(100),
    config_value VARCHAR(100)
);

INSERT INTO configuration_settings VALUES (1, 'SSL_ENABLED', 'TRUE');
INSERT INTO configuration_settings VALUES (2, 'LOGGING_LEVEL', 'INFO');
INSERT INTO configuration_settings VALUES (3, 'CACHE_ENABLED', 'FALSE');

ALTER TABLE configuration_settings ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

INSERT INTO audit_log VALUES (6, 'Added configuration tables', '2024-01-01 11:00:00', 'admin');

UPDATE configuration_settings SET config_value = 'DEBUG' WHERE config_name = 'LOGGING_LEVEL';
UPDATE configuration_settings SET config_value = 'TRUE' WHERE config_name = 'CACHE_ENABLED';

INSERT INTO projects VALUES (1005, 'Legacy Shutdown', 50000.00, '2024-06-01', '2024-12-01', 'NOT_STARTED');

ALTER TABLE projects ADD COLUMN department_owner INTEGER REFERENCES departments(dept_id);

UPDATE projects SET department_owner = 1 WHERE proj_id = 1001;
UPDATE projects SET department_owner = 1 WHERE proj_id = 1002;
UPDATE projects SET department_owner = 4 WHERE proj_id = 1003;
UPDATE projects SET department_owner = 5 WHERE proj_id = 1004;
UPDATE projects SET department_owner = 1 WHERE proj_id = 1005;

INSERT INTO audit_log VALUES (7, 'Finished final schema adjustments', '2024-01-01 12:00:00', 'admin')