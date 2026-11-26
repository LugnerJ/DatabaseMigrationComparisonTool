DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    dept_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_user_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Marketing', 200000.00, 'Building B');
INSERT INTO users (user_id, username, email, dept_id) VALUES (1, 'admin_user', 'admin@corp.com', 1);
INSERT INTO users (user_id, username, email, dept_id) VALUES (2, 'dev_lead', 'dev@corp.com', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_user_id) VALUES (101, 'Migration Alpha', '2023-01-01', '2023-12-31', 2);
INSERT INTO project_tasks (task_id, project_id, description, priority, assigned_to, due_date) VALUES (1, 101, 'Setup Database', 1, 2, '2023-02-01 10:00:00');
INSERT INTO project_tasks (task_id, project_id, description, priority, assigned_to, due_date) VALUES (2, 101, 'Define Tables', 1, 2, '2023-02-15 10:00:00');
INSERT INTO project_tasks (task_id, project_id, description, priority, assigned_to, due_date) VALUES (3, 101, 'Setup Users', 2, 1, '2023-03-01 10:00:00');
INSERT INTO project_tasks (task_id, project_id, description, priority, assigned_to, due_date) VALUES (4, 101, 'Define Permissions', 2, 1, '2023-03-15 10:00:00');
INSERT INTO project_tasks (task_id, project_id, description, priority, assigned_to, due_date) VALUES (5, 101, 'Performance Test', 3, 2, '2023-04-01 10:00:00');
INSERT INTO project_tasks (task_id, project_id, description, priority, assigned_to, due_date) VALUES (6, 101, 'Security Audit', 1, 1, '2023-04-15 10:00:00');
INSERT INTO project_tasks (task_id, project_id, description, priority, assigned_to, due_date) VALUES (7, 101, 'Documentation', 4, 2, '2023-05-01 10:00:00');
INSERT INTO project_tasks (task_id, project_id, description, priority, assigned_to, due_date) VALUES (8, 101, 'Code Review', 2, 2, '2023-05-15 10:00:00');
INSERT INTO project_tasks (task_id, project_id, description, priority, assigned_to, due_date) VALUES (9, 101, 'Final Deploy', 1, 1, '2023-06-01 10:00:00');
INSERT INTO project_tasks (task_id, project_id, description, priority, assigned_to, due_date) VALUES (10, 101, 'System Cleanup', 5, 1, '2023-06-15 10:00:00');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN creation_log TEXT;
ALTER TABLE project_tasks ADD COLUMN update_log TEXT;
ALTER TABLE project_tasks ADD COLUMN label_color VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN slack_channel VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_ref VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE project_tasks ADD COLUMN build_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN deployment_region VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN api_version VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN feature_flag_key VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_beta BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN retention_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN cache_duration_seconds INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN last_error_message TEXT;
ALTER TABLE project_tasks ADD COLUMN notification_preference VARCHAR(15);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_encrypted BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN salt_value VARCHAR(64);
ALTER TABLE project_tasks ADD COLUMN checksum VARCHAR(64);
ALTER TABLE project_tasks ADD COLUMN signature VARCHAR(128);
ALTER TABLE project_tasks ADD COLUMN access_scope VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN requires_mfa BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN session_timeout_min INTEGER;
ALTER TABLE project_tasks ADD COLUMN max_concurrent_users INTEGER;
ALTER TABLE project_tasks ADD COLUMN request_limit_per_min INTEGER;
ALTER TABLE project_tasks ADD COLUMN disk_usage_kb INTEGER;
ALTER TABLE project_tasks ADD COLUMN network_usage_kb INTEGER;
ALTER TABLE project_tasks ADD COLUMN cpu_usage_pct INTEGER;
ALTER TABLE project_tasks ADD COLUMN ram_usage_mb INTEGER;
ALTER TABLE project_tasks ADD COLUMN gpu_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN storage_bucket_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN retention_policy_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN geo_fencing_allowed_countries TEXT;
ALTER TABLE project_tasks ADD COLUMN is_read_only BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN auto_backup_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN backup_frequency_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_backup_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN recovery_point_objective_min INTEGER;
ALTER TABLE project_tasks ADD COLUMN recovery_time_objective_min INTEGER;
ALTER TABLE project_tasks ADD COLUMN service_level_agreement_tier VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN compliance_standard VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN vendor_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN budget_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN chargeback_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN department_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN business_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN technical_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN confluence_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN bitbucket_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN bamboo_build_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN production_ready BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN staging_ready BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN uat_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN security_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN legal_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN compliance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN release_date DATE;
ALTER TABLE project_tasks ADD COLUMN deprecated_date DATE;
ALTER TABLE project_tasks ADD COLUMN replacement_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN migration_script_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN rollback_script_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN test_suite_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN performance_benchmark_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN architecture_diagram_path VARCHAR(255)