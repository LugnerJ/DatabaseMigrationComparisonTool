DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS system_audit_logs;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS report_viewer;
CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE department_hierarchy (
    dept_id INTEGER PRIMARY KEY,
    parent_id INTEGER,
    dept_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES department_hierarchy(dept_id),
    rank_level INTEGER DEFAULT 1,
    hire_date DATE DEFAULT CURRENT_DATE,
    metadata_info TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(user_id),
    project_status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    workload_percent INTEGER DEFAULT 100
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_description TEXT,
    priority_score INTEGER,
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100),
    user_name VARCHAR(50),
    details TEXT
);
GRANT SELECT, INSERT, UPDATE ON department_hierarchy TO service_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_manager;
GRANT SELECT ON department_hierarchy TO report_viewer;
GRANT SELECT ON user_profiles TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
INSERT INTO department_hierarchy (dept_id, dept_name) VALUES (1, 'Engineering');
INSERT INTO department_hierarchy (dept_id, dept_name) VALUES (2, 'Marketing');
INSERT INTO department_hierarchy (dept_id, dept_name) VALUES (3, 'Human Resources');
INSERT INTO user_profiles (username, email, dept_id, rank_level) VALUES ('admin_user', 'admin@company.com', 1, 10);
INSERT INTO projects (project_name, budget, start_date, end_date, manager_id) VALUES ('Database Migration', 50000.00, '2023-01-01', '2023-12-31', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority_score, estimated_hours) VALUES (1, 1, 'Refactor schema', 5, 120);
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('INITIALIZE', 'ALL', 'system', 'Migration completed successfully');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('CONFIG', 'department_hierarchy', 'admin', 'Populated initial departments');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('USER_ADD', 'user_profiles', 'admin', 'Added default admin user');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('PROJECT_ADD', 'projects', 'admin', 'Initialized migration project');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('TASK_ADD', 'project_tasks', 'admin', 'Created base migration task');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('GRANT', 'ALL', 'admin', 'Permissions assigned to service_manager');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('GRANT', 'ALL', 'admin', 'Permissions assigned to report_viewer');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('SCHEMA_VAL', 'department_hierarchy', 'system', 'Integrity check passed');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('SCHEMA_VAL', 'user_profiles', 'system', 'Integrity check passed');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('SCHEMA_VAL', 'projects', 'system', 'Integrity check passed');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('SCHEMA_VAL', 'project_members', 'system', 'Integrity check passed');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('SCHEMA_VAL', 'project_tasks', 'system', 'Integrity check passed');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('VERSION', 'system_audit_logs', 'system', 'Version 1.0.0 Stable');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('STATUS', 'system_audit_logs', 'system', 'All tables ready');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('CLEANUP', 'ALL', 'system', 'Temp files cleared');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('MONITOR', 'ALL', 'system', 'Monitoring enabled');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('NETWORK', 'ALL', 'system', 'Endpoints configured');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('SECURITY', 'ALL', 'system', 'TLS enabled');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('STORAGE', 'ALL', 'system', 'Tablespace attached');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('CACHE', 'ALL', 'system', 'Cache warming init');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('MEMORY', 'ALL', 'system', 'Buffer pool set');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('LOGGING', 'ALL', 'system', 'Audit logging enabled');
INSERT INTO system_audit_logs (event_type, affected_table, user_name, details) VALUES ('READY', 'ALL', 'system', 'Migration sequence complete');