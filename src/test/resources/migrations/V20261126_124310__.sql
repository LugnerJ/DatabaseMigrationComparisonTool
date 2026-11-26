DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;
DROP ROLE IF EXISTS app_user_guest;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user_guest WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0,
    biography TEXT,
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC',
    security_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    department_code VARCHAR(10),
    project_metadata TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_token VARCHAR(255),
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    priority VARCHAR(20) DEFAULT 'medium',
    complexity_score INTEGER DEFAULT 0,
    is_flagged BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    submission_log TEXT
);

GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON users_profiles TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

ALTER TABLE users_profiles ADD COLUMN internal_id UUID DEFAULT gen_random_uuid();
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN internal_audit_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

INSERT INTO users_profiles (username, email, biography) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Alpha Project', '2023-01-01', 50000.00);
INSERT INTO project_tasks (task_title, priority) VALUES ('Initial Database Setup', 'high');
INSERT INTO project_tasks (task_title, priority) VALUES ('Security Audit', 'critical');
INSERT INTO project_tasks (task_title, priority) VALUES ('Documentation Writing', 'low');
INSERT INTO project_tasks (task_title, priority) VALUES ('API Implementation', 'medium');
INSERT INTO project_tasks (task_title, priority) VALUES ('Client Meeting', 'high');
INSERT INTO project_tasks (task_title, priority) VALUES ('QA Testing', 'medium');
INSERT INTO project_tasks (task_title, priority) VALUES ('Production Deployment', 'critical');
INSERT INTO project_tasks (task_title, priority) VALUES ('Feature Refactoring', 'low');
INSERT INTO project_tasks (task_title, priority) VALUES ('Bug Fixing', 'high');
INSERT INTO project_tasks (task_title, priority) VALUES ('Module Optimization', 'medium');
INSERT INTO project_tasks (task_title, priority) VALUES ('Legacy Data Migration', 'medium');
INSERT INTO project_tasks (task_title, priority) VALUES ('Third-party Integration', 'high');
INSERT INTO project_tasks (task_title, priority) VALUES ('Server Maintenance', 'low');
INSERT INTO project_tasks (task_title, priority) VALUES ('User Feedback Review', 'medium');
INSERT INTO project_tasks (task_title, priority) VALUES ('Security Patching', 'critical');
INSERT INTO project_tasks (task_title, priority) VALUES ('UI Design Update', 'low');
INSERT INTO project_tasks (task_title, priority) VALUES ('Log Analysis', 'medium');
INSERT INTO project_tasks (task_title, priority) VALUES ('Storage Scaling', 'high');
INSERT INTO project_tasks (task_title, priority) VALUES ('Cost Estimation', 'low');
INSERT INTO project_tasks (task_title, priority) VALUES ('Partner Coordination', 'medium');
INSERT INTO project_tasks (task_title, priority) VALUES ('Internal Training', 'low');
INSERT INTO project_tasks (task_title, priority) VALUES ('License Renewal', 'high');
INSERT INTO project_tasks (task_title, priority) VALUES ('Drafting Final Reports', 'medium');
INSERT INTO project_tasks (task_title, priority) VALUES ('Repository Cleanup', 'low');
INSERT INTO project_tasks (task_title, priority) VALUES ('Performance Benchmarking', 'medium');
INSERT INTO project_tasks (task_title, priority) VALUES ('Email Notification Setup', 'high');
INSERT INTO project_tasks (task_title, priority) VALUES ('External Audit Preparation', 'critical');
INSERT INTO project_tasks (task_title, priority) VALUES ('Database Indexing', 'medium');
INSERT INTO project_tasks (task_title, priority) VALUES ('Network Optimization', 'high');
INSERT INTO project_tasks (task_title, priority) VALUES ('Backup Validation', 'critical');
INSERT INTO project_tasks (task_title, priority) VALUES ('Security Hardening', 'high');
INSERT INTO project_tasks (task_title, priority) VALUES ('Asset Inventory', 'low');
INSERT INTO project_tasks (task_title, priority) VALUES ('Team Sync', 'medium');
INSERT INTO project_tasks (task_title, priority) VALUES ('Vendor Review', 'low');
INSERT INTO project_tasks (task_title, priority) VALUES ('Strategy Development', 'high');
INSERT INTO project_tasks (task_title, priority) VALUES ('Market Analysis', 'medium');
INSERT INTO project_tasks (task_title, priority) VALUES ('Competitive Research', 'low');
INSERT INTO project_tasks (task_title, priority) VALUES ('Customer Survey', 'medium');
INSERT INTO project_tasks (task_title, priority) VALUES ('Platform Update', 'high');
INSERT INTO project_tasks (task_title, priority) VALUES ('Code Review', 'medium');
INSERT INTO project_tasks (task_title, priority) VALUES ('Unit Testing', 'high');
INSERT INTO project_tasks (task_title, priority) VALUES ('Integration Testing', 'medium');
INSERT INTO project_tasks (task_title, priority) VALUES ('System Monitoring', 'low');
INSERT INTO project_tasks (task_title, priority) VALUES ('Help Desk Setup', 'medium');
INSERT INTO project_tasks (task_title, priority) VALUES ('Documentation Portal', 'low');
INSERT INTO project_tasks (task_title, priority) VALUES ('Knowledge Base Entry', 'low');
INSERT INTO project_tasks (task_title, priority) VALUES ('Meeting Minutes', 'low');
INSERT INTO project_tasks (task_title, priority) VALUES ('Project Closing', 'high');
INSERT INTO project_tasks (task_title, priority) VALUES ('Final Review', 'critical')