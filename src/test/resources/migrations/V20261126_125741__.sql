DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    preferences JSON,
    last_login TIMESTAMP
);

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    contact_email VARCHAR(255)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_manager;

GRANT SELECT ON TABLE users TO report_viewer;
GRANT SELECT ON TABLE user_profiles TO report_viewer;
GRANT SELECT ON TABLE organizations TO report_viewer;
GRANT SELECT ON TABLE projects TO report_viewer;
GRANT SELECT ON TABLE project_members TO report_viewer;
GRANT SELECT ON TABLE project_tasks TO report_viewer;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO organizations (name, industry) VALUES ('Tech Corp', 'Software');
INSERT INTO projects (org_id, name, budget, status) VALUES (1, 'Alpha Project', 50000.00, 'Active');

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE organizations ADD COLUMN registration_number VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN phone_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE organizations ADD COLUMN website_url TEXT;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;

INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Initial Setup', 1, 10);

-- Extensive column modifications to ensure table bloat/reorganization logic is tested
ALTER TABLE users ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE organizations ADD COLUMN headquarter_city VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE organizations ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN referral_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE organizations ADD COLUMN employee_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score NUMERIC(5,2);
ALTER TABLE user_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE organizations ADD COLUMN annual_revenue NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);