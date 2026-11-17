DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0,
    biography TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(100) DEFAULT 'UTC',
    account_status VARCHAR(50) DEFAULT 'verified'
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(id),
    avatar_url VARCHAR(1024),
    date_of_birth DATE,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    company_name VARCHAR(255),
    job_title VARCHAR(255),
    linkedin_profile VARCHAR(512),
    github_profile VARCHAR(512),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER NOT NULL REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    currency VARCHAR(3) DEFAULT 'USD',
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    user_id INTEGER NOT NULL REFERENCES users(id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    assigned_user_id INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    tags VARCHAR(255)[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;

INSERT INTO users (username, email, biography) VALUES ('admin_user', 'admin@system.local', 'Primary system administrator');
INSERT INTO projects (name, description, owner_id, budget) VALUES ('Migration Project', 'Database schema migration', 1, 5000.00);
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Initial Setup', 'Initialize the database schema');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'User Management', 'Implement user authentication system');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Reporting', 'Build analytics dashboard');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Optimization', 'Performance tuning');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Testing', 'QA cycle');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Documentation', 'Write API docs');

ALTER TABLE users ADD COLUMN external_id UUID;
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;

INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@system.local');
INSERT INTO user_profiles (user_id, city, country) VALUES (2, 'New York', 'USA');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');

UPDATE project_tasks SET status = 'in_progress' WHERE id = 1;
UPDATE project_tasks SET status = 'pending' WHERE id = 2;
UPDATE project_tasks SET actual_hours = 5 WHERE id = 1;

INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Security Audit', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Database Backup', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Refactoring', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Dependency Update', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Cleanup', 'pending');

UPDATE users SET email_verified = TRUE WHERE id = 1;
UPDATE projects SET status = 'active' WHERE id = 1;
UPDATE project_tasks SET tags = ARRAY['urgent', 'security'] WHERE id = 3;
UPDATE project_tasks SET tags = ARRAY['maintenance'] WHERE id = 4;

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;

INSERT INTO users (username, email) VALUES ('manager_one', 'mgr1@system.local');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Manager');

UPDATE projects SET category = 'Engineering' WHERE id = 1;
UPDATE projects SET is_public = TRUE WHERE id = 1;
UPDATE project_tasks SET is_flagged = TRUE WHERE id = 3;

GRANT SELECT ON users TO application_user;
GRANT SELECT ON projects TO application_user;
GRANT SELECT ON project_tasks TO application_user;

CREATE TABLE logs_archive (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_data TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO logs_archive (event_type, event_data) VALUES ('MIGRATION_START', 'Initializing system tables');
INSERT INTO logs_archive (event_type, event_data) VALUES ('MIGRATION_END', 'Setup completed successfully');