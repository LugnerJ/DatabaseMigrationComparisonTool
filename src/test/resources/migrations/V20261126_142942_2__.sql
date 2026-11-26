DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS session_tokens;
DROP TABLE IF EXISTS resource_permissions;
DROP TABLE IF EXISTS user_roles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS auditor_role;
DROP USER IF EXISTS admin_svc;
DROP USER IF EXISTS report_svc;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INT REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE organization_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_desc TEXT,
    actor_id INT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_configurations (
    config_key VARCHAR(255) PRIMARY KEY,
    config_value TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INT,
    action VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE session_tokens (
    token_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    token_string VARCHAR(512),
    expires_at TIMESTAMP
);

CREATE TABLE resource_permissions (
    perm_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100),
    resource_name VARCHAR(100),
    can_read BOOLEAN DEFAULT FALSE,
    can_write BOOLEAN DEFAULT FALSE,
    can_delete BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE auditor_role;

CREATE USER admin_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO manager_role;
GRANT SELECT ON TABLE departments TO manager_role;
GRANT SELECT ON TABLE project_assignments TO manager_role;

GRANT SELECT ON TABLE users TO employee_role;
GRANT SELECT ON TABLE projects TO employee_role;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO employee_role;
GRANT SELECT, INSERT ON TABLE task_comments TO employee_role;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_role;

GRANT manager_role TO admin_svc;
GRANT auditor_role TO report_svc;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN category_id INT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE tasks ADD COLUMN blocker_id INT;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INT;
ALTER TABLE project_assignments ADD COLUMN weekly_capacity NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INT;
ALTER TABLE organization_logs ADD COLUMN severity_level INT;
ALTER TABLE organization_logs ADD COLUMN request_id UUID;
ALTER TABLE organization_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE organization_logs ADD COLUMN user_agent TEXT;
ALTER TABLE system_configurations ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE system_configurations ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE system_configurations ADD COLUMN backup_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE system_configurations ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_trails ADD COLUMN old_value_blob TEXT;
ALTER TABLE audit_trails ADD COLUMN new_value_blob TEXT;
ALTER TABLE audit_trails ADD COLUMN source_app VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN change_reason TEXT;
ALTER TABLE session_tokens ADD COLUMN device_id VARCHAR(255);
ALTER TABLE session_tokens ADD COLUMN location_coords VARCHAR(100);
ALTER TABLE session_tokens ADD COLUMN is_revoked BOOLEAN DEFAULT FALSE;
ALTER TABLE session_tokens ADD COLUMN last_used_at TIMESTAMP;
ALTER TABLE resource_permissions ADD COLUMN granted_by VARCHAR(100);
ALTER TABLE resource_permissions ADD COLUMN expiry_date TIMESTAMP;
ALTER TABLE resource_permissions ADD COLUMN scope_id INT;
ALTER TABLE resource_permissions ADD COLUMN restriction_filter TEXT;
ALTER TABLE user_roles ADD COLUMN permissions_mask INT;
ALTER TABLE user_roles ADD COLUMN parent_role_id INT;
ALTER TABLE user_roles ADD COLUMN department_restricted BOOLEAN DEFAULT FALSE;
ALTER TABLE user_roles ADD COLUMN color_code VARCHAR(7);