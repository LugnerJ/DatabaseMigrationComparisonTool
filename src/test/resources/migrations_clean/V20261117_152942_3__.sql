DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20),
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    created_by INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    priority VARCHAR(20),
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    review_required BOOLEAN DEFAULT FALSE,
    milestone_flag BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER REFERENCES project_tasks(task_id),
    tags TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON users TO application_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;

GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO users (username, email, account_status) VALUES ('admin_user', 'admin@internal.com', 'active');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'Super', 'Admin');
INSERT INTO projects (project_name, budget, status) VALUES ('System Migration 2024', 50000.00, 'in-progress');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Initial Database Schema Design', 'high', 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Security Review', 'critical', 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Performance Tuning', 'medium', 30);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'User Acceptance Testing', 'low', 50);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Documentation Update', 'medium', 15);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Bug Fixes', 'high', 25);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Backup Implementation', 'high', 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'API Endpoint Creation', 'medium', 35);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Load Testing', 'medium', 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Production Deployment', 'critical', 5);

ALTER TABLE users ADD COLUMN last_updated_by INTEGER;
ALTER TABLE users ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 100;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN complexity_points INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN source_code_reference VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN slack_channel_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN external_issue_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deployment_window_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_method VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN performance_budget_kb INTEGER;
ALTER TABLE project_tasks ADD COLUMN logging_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN cache_strategy VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN db_index_suggestions TEXT;
ALTER TABLE project_tasks ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN compliance_check_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN retention_policy_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN data_sensitivity_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN encryption_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN service_level_objective VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_budget_impact BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN disaster_recovery_plan_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN business_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN secondary_contact_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN traffic_impact_estimate VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN cloud_resource_id VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN container_version VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN log_level_override VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN regression_test_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN smoke_test_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN deployment_strategy VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN rollback_procedure_ref VARCHAR(500)