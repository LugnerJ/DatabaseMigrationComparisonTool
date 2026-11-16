DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', '2021-03-22', 92000, 1);
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO tasks VALUES (1, 1, 'Database Setup', 'Initialize Postgres clusters', 101, '2023-02-01', 40);
INSERT INTO tasks VALUES (2, 1, 'API Design', 'Define REST endpoints', 102, '2023-02-15', 80);
INSERT INTO task_comments VALUES (1, 1, 'Initial setup complete', CURRENT_TIMESTAMP, 101);
INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead Engineer');
INSERT INTO project_assignments VALUES (2, 1, 102, 'Backend Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (action_type, table_name) VALUES ('MIGRATION_START', 'SYSTEM');
INSERT INTO audit_log (action_type, table_name) VALUES ('TABLE_CREATION', 'employees');
INSERT INTO audit_log (action_type, table_name) VALUES ('TABLE_CREATION', 'projects');
INSERT INTO audit_log (action_type, table_name) VALUES ('USER_CREATION', 'project_manager');
INSERT INTO audit_log (action_type, table_name) VALUES ('PERMISSION_GRANT', 'tasks');
INSERT INTO audit_log (action_type, table_name) VALUES ('INDEX_OPTIMIZATION', 'employees');
INSERT INTO audit_log (action_type, table_name) VALUES ('SCHEMA_UPDATE', 'departments');
INSERT INTO audit_log (action_type, table_name) VALUES ('MIGRATION_COMPLETE', 'SYSTEM');

CREATE TABLE backup_metadata (
    backup_id INTEGER PRIMARY KEY,
    backup_date DATE,
    file_path VARCHAR(500),
    is_encrypted BOOLEAN
);

INSERT INTO backup_metadata VALUES (1, CURRENT_DATE, '/tmp/db_backup_01.sql', TRUE);
INSERT INTO backup_metadata VALUES (2, CURRENT_DATE, '/tmp/db_backup_02.sql', TRUE);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(255)
);

INSERT INTO system_settings VALUES ('maintenance_mode', 'false');
INSERT INTO system_settings VALUES ('max_connections', '100');
INSERT INTO system_settings VALUES ('admin_email', 'admin@company.com');
INSERT INTO system_settings VALUES ('timeout_seconds', '30');

CREATE TABLE app_modules (
    module_id INTEGER PRIMARY KEY,
    module_name VARCHAR(100),
    version_number VARCHAR(10)
);

INSERT INTO app_modules VALUES (1, 'AUTH_MOD', '1.0.0');
INSERT INTO app_modules VALUES (2, 'PAYMENT_MOD', '1.2.5');
INSERT INTO app_modules VALUES (3, 'REPORTING_MOD', '2.0.1');

CREATE TABLE deployment_history (
    deploy_id INTEGER PRIMARY KEY,
    deployed_at TIMESTAMP,
    deployed_by VARCHAR(100),
    success BOOLEAN
);

INSERT INTO deployment_history VALUES (1, CURRENT_TIMESTAMP, 'deploy_bot', TRUE);