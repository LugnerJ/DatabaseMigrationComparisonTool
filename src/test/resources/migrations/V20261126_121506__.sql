DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS guest_reporter;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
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
    timezone VARCHAR(50) DEFAULT 'UTC',
    avatar_url VARCHAR(500),
    settings_data TEXT
);
CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    created_by INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget_limit NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES project_metadata(metadata_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_type VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES project_metadata(metadata_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(50) NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_sequence INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    commented_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_pinned BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES project_metadata(metadata_id),
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    completion_date DATE,
    notes TEXT
);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO application_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_manager;
GRANT SELECT ON users TO guest_reporter;
GRANT SELECT ON project_metadata TO guest_reporter;
GRANT SELECT ON project_tasks TO guest_reporter;
GRANT SELECT ON task_comments TO guest_reporter;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN internal_rank INTEGER;
ALTER TABLE users ADD COLUMN employee_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN impact_score NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_metadata ADD COLUMN archived_status BOOLEAN;
ALTER TABLE project_metadata ADD COLUMN version_number INTEGER;
ALTER TABLE project_metadata ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_reference VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN temporary_access BOOLEAN;
ALTER TABLE project_members ADD COLUMN expiration_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_assignments ADD COLUMN validation_status VARCHAR(50);
INSERT INTO users (username, email) VALUES ('admin_sys', 'admin@internal.local');
INSERT INTO project_metadata (project_name, description, budget_limit) VALUES ('Alpha Project', 'Core Infrastructure', 50000.00);
INSERT INTO project_metadata (project_name, description, budget_limit) VALUES ('Beta Project', 'Frontend Overhaul', 75000.00);
INSERT INTO project_metadata (project_name, description, budget_limit) VALUES ('Gamma Project', 'Database Migration', 25000.00);
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initial Setup', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Configuration', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Design Review', 'COMPLETED');
INSERT INTO project_tasks (project_id, title, status) VALUES (3, 'Schema Validation', 'OPEN');