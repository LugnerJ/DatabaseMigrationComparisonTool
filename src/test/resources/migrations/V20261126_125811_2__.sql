DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_reader;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    last_login TIMESTAMP WITH TIME ZONE,
    login_count INTEGER DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES app_users(user_id),
    full_name VARCHAR(200),
    bio TEXT,
    avatar_url VARCHAR(500),
    date_of_birth DATE,
    phone_number VARCHAR(30),
    timezone VARCHAR(100),
    security_question TEXT,
    security_answer TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES app_users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    project_status VARCHAR(50) DEFAULT 'planned',
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    category_id INTEGER
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    role_name VARCHAR(100) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    status_label VARCHAR(50) DEFAULT 'pending',
    dependency_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    complexity_score INTEGER DEFAULT 0,
    milestone_name VARCHAR(100),
    flagged_for_review BOOLEAN DEFAULT FALSE,
    qa_passed BOOLEAN DEFAULT FALSE,
    archived BOOLEAN DEFAULT FALSE
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;

ALTER TABLE app_users ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS recovery_token VARCHAR(255);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS MFA_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS notification_settings VARCHAR(500);

ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS strict_deadline BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived_at TIMESTAMP WITH TIME ZONE;

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_order INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS recurrence_rule VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS assignee_comment TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocking_task_id INTEGER;

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (owner_id, name) VALUES (1, 'Initial Project');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Setup Database Structure');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Initialize Migration Scripts');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Security Audit Phase');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Deploy to Staging');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Integration Testing');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Performance Baseline');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Documentation Drafting');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Final Review');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Production Handover');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Post-Launch Monitoring');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Client Onboarding');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Backup Strategy Setup');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Email Server Configuration');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Logging Implementation');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Metrics Tracking Setup');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Cache Layer Setup');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Load Balancer Configuration');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'SSL Certificate Renewal');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Firewall Rules Update');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Database Index Optimization');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Cleanup Old Assets');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Refactor Legacy Code');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'API Endpoint Documentation');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Unit Testing Suite Update');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Regression Testing Execution');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Third-party API Integration');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Data Migration Verification');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Cleanup Temporary Files');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Final Build Preparation');