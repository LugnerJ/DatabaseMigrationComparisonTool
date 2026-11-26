DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    full_name VARCHAR(255),
    bio TEXT,
    avatar_url VARCHAR(500),
    phone_number VARCHAR(50),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_user_profiles_users FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_projects_users FOREIGN KEY (owner_id) REFERENCES users(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_members_projects FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_members_users FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity_level VARCHAR(20),
    tags TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_tasks_projects FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_tasks_users FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;

INSERT INTO users (username, email, account_level) VALUES ('admin_root', 'admin@internal.local', 99);
INSERT INTO users (username, email, account_level) VALUES ('dev_lead', 'lead@internal.local', 50);

INSERT INTO projects (project_name, description, owner_id, budget, status) 
VALUES ('Database Overhaul', 'Migration of legacy systems to Postgres', 1, 50000.00, 'active');

INSERT INTO project_tasks (project_id, title, details, severity_level, tags) 
VALUES (1, 'Schema Design', 'Create core tables', 'high', ARRAY['architecture', 'sql']);

INSERT INTO project_tasks (project_id, title, details, severity_level, tags) 
VALUES (1, 'User Auth', 'Implement security controls', 'critical', ARRAY['security', 'backend']);

INSERT INTO project_tasks (project_id, title, details, severity_level, tags) 
VALUES (1, 'Documentation', 'Write technical specs', 'low', ARRAY['docs']);

INSERT INTO project_tasks (project_id, title, details, severity_level, tags) 
VALUES (1, 'Performance Tuning', 'Analyze indexing strategies', 'medium', ARRAY['optimization']);

INSERT INTO project_tasks (project_id, title, details, severity_level, tags) 
VALUES (1, 'Backup Strategy', 'Configure PITR', 'high', ARRAY['ops']);

INSERT INTO user_profiles (user_id, full_name, city, country) 
VALUES (1, 'System Admin', 'New York', 'USA');

INSERT INTO user_profiles (user_id, full_name, city, country) 
VALUES (2, 'Lead Developer', 'London', 'UK');

INSERT INTO project_members (project_id, user_id, role_name) 
VALUES (1, 1, 'Manager');

INSERT INTO project_members (project_id, user_id, role_name) 
VALUES (1, 2, 'Developer');

ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN priority_score FLOAT DEFAULT 0.0;
ALTER TABLE user_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50) DEFAULT 'local';
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN organization_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;