DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS service_app;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata_info TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_system(user_id),
    priority_level INTEGER DEFAULT 1,
    is_archived BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users_system(user_id),
    task_name VARCHAR(255) NOT NULL,
    complexity_score INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    notes TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    last_modified_by INTEGER REFERENCES users_system(user_id)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;

INSERT INTO users_system (username, email, metadata_info) VALUES ('admin_user', 'admin@internal.com', 'System administrator account');
INSERT INTO projects (title, description, budget) VALUES ('Migration Project', 'Complex database migration execution', 50000.00);

INSERT INTO project_tasks (project_id, task_name, complexity_score, status) VALUES (1, 'Initial Schema Design', 5, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, complexity_score, status) VALUES (1, 'Security Audit', 8, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, complexity_score, status) VALUES (1, 'User Role Mapping', 3, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, complexity_score, status) VALUES (1, 'Performance Testing', 9, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, complexity_score, status) VALUES (1, 'Backup Configuration', 4, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, complexity_score, status) VALUES (1, 'Data Sanitization', 6, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, complexity_score, status) VALUES (1, 'API Documentation', 2, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, complexity_score, status) VALUES (1, 'Cloud Deployment', 7, 'PENDING');
INSERT INTO project_tasks (project_id, task_name, complexity_score, status) VALUES (1, 'Health Checks', 3, 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, complexity_score, status) VALUES (1, 'Logging Setup', 4, 'IN_PROGRESS');

ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_system ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN permission_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users_system ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN report_to_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE users_system ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN external_reference VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_key TEXT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE users_system ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE users_system ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE users_system ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE project_members ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archival_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_system ADD COLUMN bio_text TEXT;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automation_script_id INTEGER;
ALTER TABLE users_system ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE projects ADD COLUMN sprint_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(20);
ALTER TABLE users_system ADD COLUMN badge_count INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN;
ALTER TABLE project_members ADD COLUMN hourly_rate_internal NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN validation_hash VARCHAR(64);
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE users_system ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(20)