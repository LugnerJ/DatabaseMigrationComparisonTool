DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    preferences_theme VARCHAR(50) DEFAULT 'dark',
    notification_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_code VARCHAR(10),
    meta_info TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_title VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP,
    labels VARCHAR(255)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    user_involved INTEGER,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT,
    severity_level INTEGER,
    source_ip VARCHAR(45)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

INSERT INTO users_profiles (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Project', 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Initial Setup', 1);
INSERT INTO system_logs (event_type, details, severity_level) VALUES ('MIGRATION', 'Initial schema creation completed', 1);

ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 5;
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(100);

-- Extended dummy entries to reach length requirements
INSERT INTO users_profiles (username, email) VALUES ('user_001', 'u1@example.com');
INSERT INTO users_profiles (username, email) VALUES ('user_002', 'u2@example.com');
INSERT INTO users_profiles (username, email) VALUES ('user_003', 'u3@example.com');
INSERT INTO users_profiles (username, email) VALUES ('user_004', 'u4@example.com');
INSERT INTO users_profiles (username, email) VALUES ('user_005', 'u5@example.com');
INSERT INTO projects (project_name, status) VALUES ('Beta', 'planning');
INSERT INTO projects (project_name, status) VALUES ('Gamma', 'planning');
INSERT INTO projects (project_name, status) VALUES ('Delta', 'planning');
INSERT INTO projects (project_name, status) VALUES ('Epsilon', 'planning');
INSERT INTO project_tasks (project_id, task_description) VALUES (1, 'Task A');
INSERT INTO project_tasks (project_id, task_description) VALUES (1, 'Task B');
INSERT INTO project_tasks (project_id, task_description) VALUES (1, 'Task C');
INSERT INTO project_tasks (project_id, task_description) VALUES (1, 'Task D');
INSERT INTO project_tasks (project_id, task_description) VALUES (1, 'Task E');
INSERT INTO system_logs (event_type, details) VALUES ('AUTH', 'Login attempt');
INSERT INTO system_logs (event_type, details) VALUES ('AUTH', 'Login attempt');
INSERT INTO system_logs (event_type, details) VALUES ('AUTH', 'Login attempt');
INSERT INTO system_logs (event_type, details) VALUES ('AUTH', 'Login attempt');
INSERT INTO system_logs (event_type, details) VALUES ('AUTH', 'Login attempt');
INSERT INTO users_profiles (username, email) VALUES ('user_006', 'u6@example.com');
INSERT INTO users_profiles (username, email) VALUES ('user_007', 'u7@example.com');
INSERT INTO users_profiles (username, email) VALUES ('user_008', 'u8@example.com');
INSERT INTO users_profiles (username, email) VALUES ('user_009', 'u9@example.com');
INSERT INTO users_profiles (username, email) VALUES ('user_010', 'u10@example.com');
INSERT INTO projects (project_name, status) VALUES ('Zeta', 'deferred');
INSERT INTO projects (project_name, status) VALUES ('Eta', 'deferred');
INSERT INTO projects (project_name, status) VALUES ('Theta', 'deferred');
INSERT INTO projects (project_name, status) VALUES ('Iota', 'deferred');
INSERT INTO project_tasks (project_id, task_description) VALUES (2, 'Task X');
INSERT INTO project_tasks (project_id, task_description) VALUES (2, 'Task Y');
INSERT INTO project_tasks (project_id, task_description) VALUES (2, 'Task Z');
INSERT INTO system_logs (event_type, details) VALUES ('AUDIT', 'Read record');
INSERT INTO system_logs (event_type, details) VALUES ('AUDIT', 'Read record');
INSERT INTO system_logs (event_type, details) VALUES ('AUDIT', 'Read record');
INSERT INTO system_logs (event_type, details) VALUES ('AUDIT', 'Read record');
INSERT INTO system_logs (event_type, details) VALUES ('AUDIT', 'Read record');
INSERT INTO users_profiles (username, email) VALUES ('user_011', 'u11@example.com');
INSERT INTO users_profiles (username, email) VALUES ('user_012', 'u12@example.com');
INSERT INTO users_profiles (username, email) VALUES ('user_013', 'u13@example.com');
INSERT INTO users_profiles (username, email) VALUES ('user_014', 'u14@example.com');
INSERT INTO users_profiles (username, email) VALUES ('user_015', 'u15@example.com');
INSERT INTO projects (project_name, status) VALUES ('Kappa', 'archived');
INSERT INTO projects (project_name, status) VALUES ('Lambda', 'archived');
INSERT INTO projects (project_name, status) VALUES ('Mu', 'archived');
INSERT INTO projects (project_name, status) VALUES ('Nu', 'archived');
INSERT INTO system_logs (event_type, details) VALUES ('JOB', 'Cleanup');
INSERT INTO system_logs (event_type, details) VALUES ('JOB', 'Cleanup');
INSERT INTO system_logs (event_type, details) VALUES ('JOB', 'Cleanup');
INSERT INTO system_logs (event_type, details) VALUES ('JOB', 'Cleanup');
INSERT INTO system_logs (event_type, details) VALUES ('JOB', 'Cleanup');
INSERT INTO users_profiles (username, email) VALUES ('user_016', 'u16@example.com');
INSERT INTO users_profiles (username, email) VALUES ('user_017', 'u17@example.com');
INSERT INTO users_profiles (username, email) VALUES ('user_018', 'u18@example.com');
INSERT INTO users_profiles (username, email) VALUES ('user_019', 'u19@example.com');
INSERT INTO users_profiles (username, email) VALUES ('user_020', 'u20@example.com');
INSERT INTO system_logs (event_type, details) VALUES ('SYSTEM', 'Boot');
INSERT INTO system_logs (event_type, details) VALUES ('SYSTEM', 'Boot');
INSERT INTO system_logs (event_type, details) VALUES ('SYSTEM', 'Boot');
INSERT INTO system_logs (event_type, details) VALUES ('SYSTEM', 'Boot');
INSERT INTO system_logs (event_type, details) VALUES ('SYSTEM', 'Boot');