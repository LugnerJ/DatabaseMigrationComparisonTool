DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_units;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_parameters;
DROP TABLE IF EXISTS security_keys;
DROP TABLE IF EXISTS notification_templates;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS access_control_lists;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS users;

DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS guest_role;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS worker_user;

CREATE TABLE organization_units (
    unit_id INT PRIMARY KEY,
    unit_name VARCHAR(255) NOT NULL,
    parent_unit_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    unit_id INT REFERENCES organization_units(unit_id),
    budget NUMERIC(15, 2),
    location_code CHAR(5)
);

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    status_flag BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    biography TEXT,
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INT DEFAULT 1,
    status_code VARCHAR(20)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_description VARCHAR(100),
    joined_at DATE
);

CREATE TABLE project_milestones (
    milestone_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    milestone_id INT REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    assigned_user_id INT REFERENCES users(user_id),
    hours_estimated INT
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id INT PRIMARY KEY,
    action_type VARCHAR(50),
    user_id INT,
    target_table VARCHAR(50),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255),
    is_active BOOLEAN
);

CREATE TABLE notification_templates (
    template_id INT PRIMARY KEY,
    template_name VARCHAR(100),
    subject_line VARCHAR(255),
    body_content TEXT
);

CREATE TABLE security_keys (
    key_id INT PRIMARY KEY,
    key_value VARCHAR(512),
    encryption_type VARCHAR(50),
    valid_until TIMESTAMP
);

CREATE TABLE access_control_lists (
    acl_id INT PRIMARY KEY,
    role_name VARCHAR(50),
    resource_name VARCHAR(100),
    access_permission VARCHAR(10)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE guest_role;

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER worker_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO manager_role;
GRANT SELECT ON projects TO guest_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO developer_role;
GRANT ALL PRIVILEGES ON audit_logs TO admin_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE organization_units ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_score INT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE system_configurations ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE security_keys ADD COLUMN rotation_date DATE;
ALTER TABLE notification_templates ADD COLUMN sender_email VARCHAR(255);