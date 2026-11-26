DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS department_assets;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS migration_user_dev;
DROP USER IF EXISTS migration_user_prod;
CREATE USER migration_user_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_user_prod WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_departments (
department_id INTEGER PRIMARY KEY,
department_name VARCHAR(255) NOT NULL,
budget NUMERIC(15, 2),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE department_assets (
asset_id INTEGER PRIMARY KEY,
department_id INTEGER REFERENCES company_departments(department_id),
asset_name VARCHAR(255),
acquisition_date DATE,
status_code SMALLINT
);
CREATE TABLE project_details (
project_id INTEGER PRIMARY KEY,
project_name VARCHAR(255),
priority_level INTEGER,
start_date DATE,
end_date DATE,
budget_allocated NUMERIC(15, 2)
);
CREATE TABLE employee_assignments (
assignment_id INTEGER PRIMARY KEY,
employee_id INTEGER,
project_id INTEGER REFERENCES project_details(project_id),
role_description TEXT,
is_active BOOLEAN
);
CREATE TABLE project_tasks (
task_id INTEGER PRIMARY KEY,
project_id INTEGER REFERENCES project_details(project_id),
task_description TEXT,
assigned_to INTEGER,
due_date TIMESTAMP,
completion_percentage REAL
);
CREATE TABLE system_logs (
log_id SERIAL PRIMARY KEY,
event_type VARCHAR(100),
event_message TEXT,
recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
severity_index INTEGER
);
INSERT INTO company_departments VALUES (1, 'Engineering', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO company_departments VALUES (2, 'Marketing', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO project_details VALUES (101, 'Data Migration', 1, '2023-01-01', '2023-12-31', 100000.00);
INSERT INTO project_details VALUES (102, 'Cloud Transition', 2, '2024-01-01', '2024-06-30', 200000.00);
INSERT INTO department_assets VALUES (1, 1, 'Server Cluster A', '2023-01-15', 1);
INSERT INTO department_assets VALUES (2, 1, 'Workstation B', '2023-02-10', 1);
INSERT INTO employee_assignments VALUES (500, 999, 101, 'Lead Architect', TRUE);
INSERT INTO employee_assignments VALUES (501, 998, 102, 'DevOps Engineer', TRUE);
INSERT INTO project_tasks VALUES (1, 101, 'Initial Backup', 999, '2023-02-01 09:00:00', 100.0);
INSERT INTO project_tasks VALUES (2, 101, 'Schema Mapping', 999, '2023-03-01 09:00:00', 50.0);
INSERT INTO project_tasks VALUES (3, 102, 'Infrastructure Setup', 998, '2024-02-01 09:00:00', 10.0);
GRANT SELECT, INSERT, UPDATE ON company_departments TO migration_user_dev;
GRANT SELECT, INSERT, UPDATE ON department_assets TO migration_user_dev;
GRANT SELECT, INSERT, UPDATE ON project_details TO migration_user_dev;
GRANT SELECT, INSERT, UPDATE ON employee_assignments TO migration_user_dev;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_user_dev;
GRANT SELECT ON system_logs TO migration_user_dev;
GRANT SELECT ON company_departments TO migration_user_prod;
GRANT SELECT ON department_assets TO migration_user_prod;
GRANT SELECT ON project_details TO migration_user_prod;
GRANT SELECT ON employee_assignments TO migration_user_prod;
GRANT SELECT ON project_tasks TO migration_user_prod;
ALTER TABLE company_departments ADD COLUMN location_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_details ADD COLUMN owner_id INTEGER;
ALTER TABLE project_details ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE system_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN request_id UUID;
ALTER TABLE department_assets ADD COLUMN purchase_order_number VARCHAR(50);
ALTER TABLE department_assets ADD COLUMN maintenance_cycle_months INTEGER;
ALTER TABLE employee_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE employee_assignments ADD COLUMN hours_allocated NUMERIC(5, 2);
UPDATE company_departments SET location_code = 'HQ-01' WHERE department_id = 1;
UPDATE company_departments SET location_code = 'HQ-02' WHERE department_id = 2;
UPDATE project_tasks SET is_urgent = FALSE WHERE completion_percentage < 50;
UPDATE project_tasks SET is_urgent = TRUE WHERE completion_percentage >= 50;
INSERT INTO system_logs (event_type, event_message, severity_index) VALUES ('INFO', 'Migration sequence initialized', 1);
INSERT INTO system_logs (event_type, event_message, severity_index) VALUES ('DEBUG', 'Table structure validation complete', 0);
INSERT INTO system_logs (event_type, event_message, severity_index) VALUES ('SUCCESS', 'User privileges applied', 2);
INSERT INTO system_logs (event_type, event_message, severity_index) VALUES ('NOTICE', 'Post-alter updates applied', 1);
SELECT count(*) FROM company_departments;
SELECT count(*) FROM project_tasks;
SELECT department_name FROM company_departments WHERE budget > 300000;
SELECT project_name FROM project_details WHERE priority_level = 1;
SELECT log_id, event_message FROM system_logs ORDER BY recorded_at DESC;
SELECT * FROM department_assets WHERE status_code = 1;
SELECT * FROM employee_assignments WHERE is_active = TRUE;
UPDATE company_departments SET is_remote = TRUE WHERE department_id = 2;
UPDATE company_departments SET is_remote = FALSE WHERE department_id = 1;
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE project_tasks SET complexity_score = 8 WHERE task_id = 2;
UPDATE project_tasks SET complexity_score = 3 WHERE task_id = 3;
COMMIT;