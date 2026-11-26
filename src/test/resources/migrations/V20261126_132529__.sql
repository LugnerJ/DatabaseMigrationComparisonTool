DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_data VARCHAR(500),
    department VARCHAR(100),
    access_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description VARCHAR(1000),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users_system(id),
    priority_code INTEGER,
    created_by VARCHAR(100),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_system(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    assigned_hours INTEGER,
    remarks VARCHAR(500)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    task_description VARCHAR(1000),
    assigned_to INTEGER REFERENCES users_system(id),
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    difficulty_level INTEGER,
    estimated_cost NUMERIC(12, 2),
    actual_cost NUMERIC(12, 2),
    phase_name VARCHAR(100),
    tags VARCHAR(255),
    internal_notes VARCHAR(1000),
    review_status VARCHAR(50),
    approver_id INTEGER REFERENCES users_system(id),
    submission_date TIMESTAMP WITH TIME ZONE,
    audit_log VARCHAR(500)
);
INSERT INTO users_system (username, email, department) VALUES ('admin_user', 'admin@corp.com', 'IT');
INSERT INTO users_system (username, email, department) VALUES ('dev_lead', 'lead@corp.com', 'Engineering');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Alpha', 'Core System Upgrade', 50000.00, 'IN_PROGRESS');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
GRANT SELECT, INSERT, UPDATE ON users_system TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN log_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN client_feedback VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users_system ADD COLUMN temp_token VARCHAR(255);
ALTER TABLE users_system ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users_system ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users_system ADD COLUMN encryption_version INTEGER DEFAULT 1;
ALTER TABLE users_system ADD COLUMN session_timeout INTEGER DEFAULT 3600;
ALTER TABLE users_system ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN availability_percentage INTEGER DEFAULT 100;
ALTER TABLE project_members ADD COLUMN vacation_dates VARCHAR(500);
ALTER TABLE project_members ADD COLUMN expertise_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN git_branch_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE project_tasks ADD COLUMN build_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN bug_ticket_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN auto_close_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN comment_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN attachment_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN original_estimate_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_logged INTEGER;
ALTER TABLE project_tasks ADD COLUMN overhead_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers_list VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN configuration_snapshot VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN alert_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN notification_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN persistence_mode VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN routing_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN cache_duration_seconds INTEGER;
ALTER TABLE project_tasks ADD COLUMN fallback_strategy VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN retry_policy VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN circuit_breaker_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN request_timeout_ms INTEGER;
ALTER TABLE project_tasks ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN span_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN environment_vars VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN runtime_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN hardware_requirements VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_nodes VARCHAR(1000)