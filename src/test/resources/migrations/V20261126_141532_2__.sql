DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS access_logs;
DROP TABLE IF EXISTS system_configurations;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reader;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50),
    industry VARCHAR(100),
    established_date DATE
);

CREATE TABLE organization_departments (
    dept_id SERIAL PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name VARCHAR(200) NOT NULL,
    cost_center VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES organization_departments(dept_id),
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES app_users(user_id),
    role_assigned VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INT,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    change_description TEXT,
    changed_by INT REFERENCES app_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INT REFERENCES app_users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES app_users(user_id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE access_logs (
    log_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    access_time TIMESTAMP WITH TIME ZONE,
    ip_address VARCHAR(45)
);

CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255),
    is_encrypted BOOLEAN
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON organization_departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_history TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON access_logs TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_configurations TO app_admin;

GRANT SELECT ON app_users TO app_reader;
GRANT SELECT ON organizations TO app_reader;
GRANT SELECT ON organization_departments TO app_reader;
GRANT SELECT ON projects TO app_reader;
GRANT SELECT ON project_tasks TO app_reader;

ALTER TABLE app_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE organizations ADD COLUMN registration_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE task_comments ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE access_logs ADD COLUMN session_id VARCHAR(255);
ALTER TABLE system_configurations ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN environment_scope VARCHAR(50);

INSERT INTO system_configurations (config_key, config_value, is_encrypted, last_updated_by, environment_scope) VALUES ('MAX_LOGIN_ATTEMPTS', '5', FALSE, 'system_init', 'production');
INSERT INTO system_configurations (config_key, config_value, is_encrypted, last_updated_by, environment_scope) VALUES ('ENABLE_LOGGING', 'true', FALSE, 'system_init', 'production');
INSERT INTO system_configurations (config_key, config_value, is_encrypted, last_updated_by, environment_scope) VALUES ('API_TIMEOUT', '30000', FALSE, 'system_init', 'production');

UPDATE project_tasks SET status = 'pending' WHERE status IS NULL;
UPDATE projects SET status = 'active' WHERE status IS NULL;

-- Adding documentation and metadata structures
CREATE TABLE schema_version_log (
    version_id SERIAL PRIMARY KEY,
    version_name VARCHAR(100),
    applied_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO schema_version_log (version_name) VALUES ('v1.0.0_initial_schema');

-- Complex maintenance query to ensure integrity
UPDATE app_users SET is_active = FALSE WHERE email IS NULL OR email = '';

-- Final cleanup of potentially duplicate entries in access logs
DELETE FROM access_logs WHERE log_id IN (
    SELECT log_id FROM (
        SELECT log_id, ROW_NUMBER() OVER(PARTITION BY username, access_time ORDER BY log_id) as row_num 
        FROM access_logs
    ) t WHERE t.row_num > 1
);