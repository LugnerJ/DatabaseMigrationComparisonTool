DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE,
    updated_at TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_profiles(id),
    role_description TEXT,
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employee_profiles(id),
    task_name VARCHAR(500) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    table_name VARCHAR(100),
    performed_by VARCHAR(100),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE system_settings (
    id SERIAL PRIMARY KEY,
    setting_key VARCHAR(100) UNIQUE NOT NULL,
    setting_value TEXT,
    environment VARCHAR(50)
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO app_user_read;
GRANT SELECT ON employee_profiles TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_user_write;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO employee_profiles (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'jdoe@example.com', 95000.00);
INSERT INTO employee_profiles (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jsmith@example.com', 105000.00);
INSERT INTO employee_profiles (department_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Brown', 'bbrown@example.com', 75000.00);
INSERT INTO employee_profiles (department_id, first_name, last_name, email, salary) VALUES (3, 'Alice', 'White', 'awhite@example.com', 82000.00);
INSERT INTO employee_profiles (department_id, first_name, last_name, email, salary) VALUES (4, 'Charlie', 'Black', 'cblack@example.com', 65000.00);

INSERT INTO projects (name, budget, status) VALUES ('Cloud Migration', 500000.00, 'active');
INSERT INTO projects (name, budget, status) VALUES ('HR Portal Refactor', 150000.00, 'in_progress');
INSERT INTO projects (name, budget, status) VALUES ('Marketing Q4 Campaign', 200000.00, 'planned');
INSERT INTO projects (name, budget, status) VALUES ('Sales CRM Integration', 300000.00, 'active');
INSERT INTO projects (name, budget, status) VALUES ('Database Optimization', 100000.00, 'planned');

INSERT INTO system_settings (setting_key, setting_value, environment) VALUES ('MAX_RETRIES', '5', 'prod');
INSERT INTO system_settings (setting_key, setting_value, environment) VALUES ('MAINTENANCE_MODE', 'false', 'prod');
INSERT INTO system_settings (setting_key, setting_value, environment) VALUES ('API_VERSION', '2.1.0', 'prod');
INSERT INTO system_settings (setting_key, setting_value, environment) VALUES ('LOG_LEVEL', 'INFO', 'prod');
INSERT INTO system_settings (setting_key, setting_value, environment) VALUES ('TIMEOUT_SECONDS', '30', 'prod');

ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employee_profiles ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);

INSERT INTO audit_logs (event_type, table_name, performed_by, details) VALUES ('MIGRATION', 'SYSTEM', 'admin', 'Completed initialization of database structure');
INSERT INTO audit_logs (event_type, table_name, performed_by, details) VALUES ('SETUP', 'departments', 'admin', 'Added initial department records');
INSERT INTO audit_logs (event_type, table_name, performed_by, details) VALUES ('SETUP', 'projects', 'admin', 'Added initial project records');
INSERT INTO audit_logs (event_type, table_name, performed_by, details) VALUES ('SETUP', 'employees', 'admin', 'Added initial employee records');
INSERT INTO audit_logs (event_type, table_name, performed_by, details) VALUES ('CONFIG', 'settings', 'admin', 'Configured base system settings');

UPDATE employee_profiles SET internal_phone = '555-0101' WHERE first_name = 'John';
UPDATE employee_profiles SET internal_phone = '555-0102' WHERE first_name = 'Jane';
UPDATE employee_profiles SET internal_phone = '555-0103' WHERE first_name = 'Bob';
UPDATE employee_profiles SET internal_phone = '555-0104' WHERE first_name = 'Alice';
UPDATE employee_profiles SET internal_phone = '555-0105' WHERE first_name = 'Charlie';

UPDATE projects SET priority_level = 1 WHERE name = 'Cloud Migration';
UPDATE projects SET priority_level = 2 WHERE name = 'Sales CRM Integration';
UPDATE projects SET priority_level = 3 WHERE name = 'HR Portal Refactor';
UPDATE projects SET priority_level = 4 WHERE name = 'Marketing Q4 Campaign';
UPDATE projects SET priority_level = 5 WHERE name = 'Database Optimization';

UPDATE departments SET description = 'Core engineering teams' WHERE code = 'ENG';
UPDATE departments SET description = 'All HR functions' WHERE code = 'HR';
UPDATE departments SET description = 'Public relations and advertising' WHERE code = 'MKT';
UPDATE departments SET description = 'Direct sales operations' WHERE code = 'SLS';
UPDATE departments SET description = 'Internal support and logistics' WHERE code = 'OPS';

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 3, 'Project Coordinator');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (3, 4, 'Creative Lead');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (4, 5, 'Sales Liaison');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 1, 'Analyze legacy DB', 1, 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'Design schema', 1, 80);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (2, 3, 'Survey staff', 2, 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (3, 4, 'Design graphics', 3, 30);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (4, 5, 'Configure CRM', 2, 60)