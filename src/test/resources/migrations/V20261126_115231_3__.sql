DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS service_app;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_auth (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users_auth(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(500) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES users_auth(user_id)
);

INSERT INTO users_auth (user_id, username, email) VALUES (1, 'admin', 'admin@system.local');
INSERT INTO projects (project_id, project_name, owner_id, budget, status) VALUES (101, 'Alpha Pipeline', 1, 50000.00, 'in_progress');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (1, 101, 1, 'Lead Architect');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (1001, 101, 'Initialize Schema', 1, 10);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (1002, 101, 'Configure Networking', 2, 20);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (1003, 101, 'Setup Database', 1, 15);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (1004, 101, 'Implement Auth', 3, 40);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (1005, 101, 'Logging Service', 2, 5);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (1006, 101, 'Metric Collection', 3, 12);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (1007, 101, 'Backup Routine', 1, 8);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (1008, 101, 'CDN Integration', 2, 25);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (1009, 101, 'Caching Logic', 2, 18);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (1010, 101, 'API Gateway', 1, 50);

GRANT SELECT, INSERT, UPDATE, DELETE ON users_auth TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;

ALTER TABLE users_auth ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_auth ADD COLUMN failed_attempts INTEGER DEFAULT 0;
ALTER TABLE users_auth ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users_auth ADD COLUMN address TEXT;
ALTER TABLE users_auth ADD COLUMN department_id INTEGER;
ALTER TABLE users_auth ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_auth ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN category_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE project_members ADD COLUMN permission_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN notification_pref BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN daily_report_email BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN temporary_access_end TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN department_access_key VARCHAR(100);
ALTER TABLE project_members ADD COLUMN skill_set_id INTEGER;
ALTER TABLE project_members ADD COLUMN internal_rating INTEGER;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN description_full TEXT;
ALTER TABLE project_tasks ADD COLUMN deadline_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN blocker_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN template_id INTEGER;
ALTER TABLE users_auth ADD COLUMN bio TEXT;
ALTER TABLE users_auth ADD COLUMN avatar_url VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN identity_provider VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users_auth ADD COLUMN session_timeout INTEGER;
ALTER TABLE users_auth ADD COLUMN organization_unit VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN hire_date DATE;
ALTER TABLE users_auth ADD COLUMN termination_date DATE;
ALTER TABLE users_auth ADD COLUMN seniority_rank INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN build_pipeline_id INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vpn_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_office_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN software_stack_id INTEGER;
ALTER TABLE project_members ADD COLUMN project_tools_access VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN file_attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE project_tasks ADD COLUMN retest_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reviewer_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN root_cause_category VARCHAR(50)