DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS application_user;
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    profile_data VARCHAR(500),
    department_code VARCHAR(50),
    access_level INTEGER DEFAULT 1,
    backup_email VARCHAR(255),
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_system(user_id),
    priority_level INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    external_reference VARCHAR(100),
    tags VARCHAR(200)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    notes VARCHAR(500)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    effort_hours INTEGER,
    completed_at TIMESTAMP,
    is_milestone BOOLEAN DEFAULT FALSE,
    dependency_id INTEGER REFERENCES project_tasks(task_id)
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users_system TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
INSERT INTO users_system (username, email, profile_data) VALUES ('admin', 'admin@sys.local', 'Primary Admin Account');
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Project', 'Initial Data Setup', 50000.00);
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Manager');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Database Schema Setup', 'COMPLETED');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Permission Configuration', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'User Creation', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Security Audit', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Performance Tuning', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Indexing Strategy', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Logging Implementation', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Backup Routine', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Disaster Recovery', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Integration Tests', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Unit Testing', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Code Review', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Documentation', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Release Prep', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Deployment', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Monitoring Setup', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Alerts Config', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Capacity Planning', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Scaling Strategy', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Cloud Sync', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Data Validation', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Error Tracking', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'User Access Review', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Audit Log Cleanup', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Query Optimization', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Schema Versioning', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Database Cleanup', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Final Cleanup', 'PENDING');
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS timezone VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_id INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS status_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS approval_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS assignee_comment VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS watcher_list VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_cost NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_cost NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resource_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS recurrence_rule VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS recurrence_end_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_by_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_modified_by_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_modified_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS revision_number INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS locked_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS color_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS notify_assignee BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS notify_creator BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sequence_index INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archival_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archived_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sync_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS external_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS source_system VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS batch_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS workflow_stage_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS flag_color VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS custom_data_field VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS internal_notes VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS group_access_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tenant_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS platform_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS engine_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS runtime_env VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS debug_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS trace_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS event_origin VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS approval_workflow_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sentiment_score NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_reason VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS related_to_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS master_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS project_phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS entry_point_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS exit_point_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS security_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS compliance_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS retention_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS data_classification_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS encryption_key_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS compression_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS storage_location_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS indexing_priority INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS cache_control_policy VARCHAR(100)