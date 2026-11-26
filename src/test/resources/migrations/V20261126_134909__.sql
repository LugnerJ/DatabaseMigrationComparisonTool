DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    preferences TEXT,
    timezone VARCHAR(50),
    language_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    completion_percentage INTEGER DEFAULT 0,
    task_type VARCHAR(50),
    is_milestone BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER REFERENCES project_tasks(task_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE user_profiles_profile_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE project_members_member_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO application_user;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Main Infrastructure', 'Core migration and platform upgrade', 50000.00);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Initial Schema Setup', 10.5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Permission Configuration', 5.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'User Management Implementation', 15.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Data Consistency Checks', 8.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Documentation Draft', 4.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Log Rotation Config', 2.5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Security Audit Prep', 12.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Performance Baseline', 6.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Client Interface Design', 20.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'API Endpoint Creation', 25.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Caching Strategy', 7.5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Database Indexing', 5.5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Deployment Pipeline', 12.5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Testing Framework', 18.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Error Handling', 9.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Unit Test Coverage', 11.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Integration Tests', 14.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Load Testing', 16.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Code Review', 22.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Final Release Prep', 30.0);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN social_links TEXT;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;