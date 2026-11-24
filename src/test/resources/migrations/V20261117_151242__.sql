DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS read_only_user;
CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    tax_identifier VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    manager_name VARCHAR(100)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    joined_at DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    event_type VARCHAR(50),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor VARCHAR(100),
    table_name VARCHAR(100),
    details TEXT
);
CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(500),
    modified_at TIMESTAMP
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_settings TO admin_user;
GRANT SELECT ON organizations TO read_only_user;
GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employees TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON project_members TO read_only_user;
GRANT SELECT ON project_tasks TO read_only_user;
GRANT SELECT ON audit_logs TO read_only_user;
GRANT SELECT ON system_settings TO read_only_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
INSERT INTO organizations VALUES (1, 'Global Corp', 'Tech', '2000-01-01', 'TAX12345', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (101, 1, 'Engineering', 500000.00, 'New York', 'Alice Smith');
INSERT INTO employees VALUES (1001, 101, 'John', 'Doe', 'john.doe@example.com', '2020-05-15', 85000.00, 'Developer', TRUE, '555-0101', '123 Main St', 'Jane Doe');
INSERT INTO projects VALUES (5001, 'Apollo', '2023-01-01', '2023-12-31', 'Active', 1, 100000.00, 'Acme Corp', 'Bob Johnson', 'Cloud migration project');
INSERT INTO project_members VALUES (9001, 5001, 1001, 'Lead', '2023-01-02');
INSERT INTO project_tasks VALUES (7001, 5001, 1001, 'Setup CI/CD', '2023-02-01', FALSE, 40);
INSERT INTO audit_logs VALUES (1, 'LOGIN', CURRENT_TIMESTAMP, 'admin', 'system', 'Admin logged in');
INSERT INTO system_settings VALUES ('MAX_RETRY', '5', CURRENT_TIMESTAMP);
INSERT INTO system_settings VALUES ('MAINTENANCE_MODE', 'FALSE', CURRENT_TIMESTAMP);
INSERT INTO system_settings VALUES ('API_VERSION', '2.0', CURRENT_TIMESTAMP);
UPDATE employees SET salary = salary * 1.05 WHERE job_title = 'Developer';
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE departments SET budget = budget + 10000 WHERE dept_name = 'Engineering';
DELETE FROM audit_logs WHERE event_time < CURRENT_DATE - INTERVAL '30 days';
DELETE FROM project_tasks WHERE is_completed = TRUE AND due_date < '2022-01-01';
CREATE TABLE backup_metadata (backup_id INTEGER PRIMARY KEY, status VARCHAR(20), run_at TIMESTAMP);
ALTER TABLE backup_metadata ADD COLUMN server_name VARCHAR(50);
INSERT INTO backup_metadata VALUES (1, 'SUCCESS', CURRENT_TIMESTAMP, 'SVR-01');
INSERT INTO audit_logs VALUES (2, 'TABLE_CREATE', CURRENT_TIMESTAMP, 'admin', 'backup_metadata', 'Created backup table');