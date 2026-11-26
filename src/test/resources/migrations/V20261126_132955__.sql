DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS app_user;

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_description TEXT,
    priority INTEGER DEFAULT 3
);

INSERT INTO users (username, email, access_level) VALUES ('admin_user', 'admin@example.com', 10);
INSERT INTO users (username, email, access_level) VALUES ('dev_user', 'dev@example.com', 5);

INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Migration', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Database Upgrade', 25000.00, 'planned');

INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Developer', 'One');

INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Infrastructure Setup', '2024-12-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Data Migration', '2025-01-15');

INSERT INTO project_assignments (project_id, milestone_id, assigned_to, task_description) VALUES (1, 1, 2, 'Configure AWS VPC');
INSERT INTO project_assignments (project_id, milestone_id, assigned_to, task_description) VALUES (1, 2, 2, 'Run pg_dump and migration scripts');

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO service_admin;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN complexity_rating INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_dept VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_milestones ADD COLUMN reviewer_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN label VARCHAR(100);
ALTER TABLE users ADD COLUMN language_pref VARCHAR(10);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_milestones ADD COLUMN verification_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN dependency_id INTEGER REFERENCES project_assignments(assignment_id);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN arch_style VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE project_members ADD COLUMN access_scope VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN fiscal_quarter VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN notification_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(255);
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN dependencies_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN audit_trail TEXT;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_vpn_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN reviewer_notes TEXT;