DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_picture_url VARCHAR(512),
    account_status VARCHAR(50) DEFAULT 'verified',
    login_attempts INT DEFAULT 0
);

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    contact_email VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE,
    hq_location VARCHAR(255),
    subscription_plan VARCHAR(50) DEFAULT 'basic'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    budget NUMERIC(15, 2),
    priority_level INT DEFAULT 1,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INT DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_user_id INT REFERENCES users(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE,
    complexity_score INT DEFAULT 1,
    tag_category VARCHAR(100)
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON TABLE users TO app_user_read;
GRANT SELECT ON TABLE organizations TO app_user_read;
GRANT SELECT ON TABLE projects TO app_user_read;
GRANT SELECT ON TABLE project_members TO app_user_read;
GRANT SELECT ON TABLE project_tasks TO app_user_read;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_user_write;

INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO organizations (org_name, industry) VALUES ('Global Tech', 'Software');
INSERT INTO projects (org_id, project_name, status) VALUES (1, 'Main Project', 'active');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Initialize Database');

ALTER TABLE users ADD COLUMN external_id VARCHAR(100);
ALTER TABLE users ADD COLUMN preference_theme VARCHAR(50);
ALTER TABLE organizations ADD COLUMN registration_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE organizations ADD COLUMN revenue_segment VARCHAR(50);
ALTER TABLE organizations ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(512);
ALTER TABLE project_members ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN icebox_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN archiving_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INT;
ALTER TABLE project_tasks ADD COLUMN secondary_assigned_user_id INT;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(512);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN password_expires_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE organizations ADD COLUMN founder_name VARCHAR(255);
ALTER TABLE organizations ADD COLUMN parent_org_id INT;
ALTER TABLE projects ADD COLUMN license_type VARCHAR(100);
ALTER TABLE project_members ADD COLUMN team_alias VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_node_id INT;
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(50);