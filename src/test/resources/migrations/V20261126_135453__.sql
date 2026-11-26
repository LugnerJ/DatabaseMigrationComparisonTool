DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE alice_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE bob_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(12, 2)
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_details(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 250000.00);

INSERT INTO employee_details (emp_id, first_name, last_name, dept_id, email) VALUES (101, 'Alice', 'Smith', 1, 'alice@company.com');
INSERT INTO employee_details (emp_id, first_name, last_name, dept_id, email) VALUES (102, 'Bob', 'Jones', 2, 'bob@company.com');

INSERT INTO projects VALUES (10, 'Cloud Migration', '2023-01-01', '2023-12-31', 101);
INSERT INTO projects VALUES (11, 'UI Redesign', '2023-06-01', '2024-06-01', 102);

INSERT INTO project_tasks VALUES (1001, 10, 'Database Setup', 1, 'IN_PROGRESS');
INSERT INTO project_tasks VALUES (1002, 10, 'API Integration', 2, 'TODO');
INSERT INTO project_tasks VALUES (1003, 11, 'Logo Design', 1, 'DONE');
INSERT INTO project_tasks VALUES (1004, 11, 'Prototype Building', 2, 'IN_PROGRESS');

INSERT INTO project_assignments VALUES (1, 1001, 101, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (2, 1002, 101, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (3, 1003, 102, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (4, 1004, 102, CURRENT_TIMESTAMP);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employee_details TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percent INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_assignments ADD COLUMN remarks TEXT;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'DSN-01' WHERE dept_id = 2;
UPDATE employee_details SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employee_details SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE projects SET progress_percent = 50 WHERE project_id = 10;
UPDATE projects SET progress_percent = 75 WHERE project_id = 11;
UPDATE project_tasks SET deadline = '2023-12-31' WHERE task_id = 1001;
UPDATE project_tasks SET deadline = '2023-11-30' WHERE task_id = 1002;
UPDATE project_tasks SET deadline = '2023-08-30' WHERE task_id = 1003;
UPDATE project_tasks SET deadline = '2023-09-30' WHERE task_id = 1004;
UPDATE project_assignments SET remarks = 'Primary lead' WHERE assignment_id = 1;
UPDATE project_assignments SET remarks = 'Secondary support' WHERE assignment_id = 2;
UPDATE project_assignments SET remarks = 'Main designer' WHERE assignment_id = 3;
UPDATE project_assignments SET remarks = 'Junior support' WHERE assignment_id = 4;

ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE employee_details RENAME COLUMN first_name TO fname;
ALTER TABLE employee_details RENAME COLUMN last_name TO lname;
ALTER TABLE projects RENAME COLUMN title TO project_title;
ALTER TABLE project_tasks RENAME COLUMN task_name TO description;
ALTER TABLE project_assignments RENAME COLUMN assigned_at TO assignment_date;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    event_type VARCHAR(50),
    details TEXT
);

INSERT INTO audit_log (event_type, details) VALUES ('MIGRATION', 'Initial tables created');
INSERT INTO audit_log (event_type, details) VALUES ('MIGRATION', 'Permissions granted');
INSERT INTO audit_log (event_type, details) VALUES ('MIGRATION', 'Columns added');
INSERT INTO audit_log (event_type, details) VALUES ('MIGRATION', 'Columns renamed');

ALTER TABLE audit_log ADD COLUMN user_performed VARCHAR(50);
UPDATE audit_log SET user_performed = 'admin' WHERE log_id > 0;

CREATE TABLE system_config (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255)
);

INSERT INTO system_config VALUES ('VERSION', '1.0.0');
INSERT INTO system_config VALUES ('MAINTENANCE_MODE', 'FALSE');
INSERT INTO system_config VALUES ('MAX_PROJECTS', '100');
INSERT INTO system_config VALUES ('DEFAULT_LOCALE', 'en_US');

ALTER TABLE system_config ADD COLUMN last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE system_config SET last_modified = CURRENT_TIMESTAMP WHERE config_key = 'VERSION';

CREATE TABLE backup_records (
    backup_id SERIAL PRIMARY KEY,
    timestamp TIMESTAMP,
    status VARCHAR(20)
);

INSERT INTO backup_records (timestamp, status) VALUES (CURRENT_TIMESTAMP, 'SUCCESS');
INSERT INTO backup_records (timestamp, status) VALUES (CURRENT_TIMESTAMP - INTERVAL '1 day', 'SUCCESS');
INSERT INTO backup_records (timestamp, status) VALUES (CURRENT_TIMESTAMP - INTERVAL '2 days', 'FAILED');

ALTER TABLE backup_records ADD COLUMN size_mb INTEGER;
UPDATE backup_records SET size_mb = 1024 WHERE status = 'SUCCESS';
UPDATE backup_records SET size_mb = 0 WHERE status = 'FAILED';

CREATE TABLE office_equipment (
    item_id INTEGER PRIMARY KEY,
    item_name VARCHAR(100),
    purchase_date DATE,
    assigned_to INTEGER REFERENCES employee_details(emp_id)
);

INSERT INTO office_equipment VALUES (1, 'Laptop', '2023-01-10', 101);
INSERT INTO office_equipment VALUES (2, 'Monitor', '2023-02-15', 102);

ALTER TABLE office_equipment ADD COLUMN serial_number VARCHAR(50);
UPDATE office_equipment SET serial_number = 'SN-0001' WHERE item_id = 1;
UPDATE office_equipment SET serial_number = 'SN-0002' WHERE item_id = 2;