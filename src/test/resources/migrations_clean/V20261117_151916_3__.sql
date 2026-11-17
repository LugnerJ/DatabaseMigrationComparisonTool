DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    user_role VARCHAR(50) DEFAULT 'viewer',
    account_status VARCHAR(20) DEFAULT 'pending',
    phone_number VARCHAR(20)
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    preferences_theme VARCHAR(50) DEFAULT 'light',
    preferences_lang VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning',
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_in_project VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity_rank INTEGER DEFAULT 1,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE user_profiles ADD CONSTRAINT fk_user_profile FOREIGN KEY (user_id) REFERENCES users(user_id);
ALTER TABLE projects ADD CONSTRAINT fk_project_owner FOREIGN KEY (owner_id) REFERENCES users(user_id);
ALTER TABLE project_members ADD CONSTRAINT fk_project_members_project FOREIGN KEY (project_id) REFERENCES projects(project_id);
ALTER TABLE project_members ADD CONSTRAINT fk_project_members_user FOREIGN KEY (user_id) REFERENCES users(user_id);
ALTER TABLE project_tasks ADD CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id);
ALTER TABLE project_tasks ADD CONSTRAINT fk_task_user FOREIGN KEY (assigned_to) REFERENCES users(user_id);
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO users (username, email, user_role) VALUES ('admin_root', 'admin@system.local', 'admin');
INSERT INTO projects (owner_id, project_name, budget, status) VALUES (1, 'Alpha Initiative', 50000.00, 'active');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'Super', 'Admin', 'Primary system administrator');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Database Initialization', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Security Hardening', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Integration Setup', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'User Management Module', 25);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Logging System', 8);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Backup Implementation', 12);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Performance Monitoring', 18);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'API Documentation', 30);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Deployment Automation', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Network Optimization', 12);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Cache Configuration', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'SSL/TLS Provisioning', 4);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Firewall Policy', 6);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Email Relay Setup', 7);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Storage Scaling', 22);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Load Balancer Audit', 14);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Containerization', 35);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Compliance Check', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Disaster Recovery Plan', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Access Control Review', 11);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Database Refactoring', 50);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Metrics Reporting', 9);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Client Portal UI', 60);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Audit Logging', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Session Management', 13);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Content Delivery', 25);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Third-party Integration', 45);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Version Control Setup', 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Issue Tracker Configuration', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Cloud Infrastructure Provisioning', 100)