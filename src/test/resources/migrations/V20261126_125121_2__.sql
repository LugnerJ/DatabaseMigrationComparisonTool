DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_user;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(50),
    login_count INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_user_id INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE,
    priority_value INTEGER,
    audit_log_info TEXT
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO users (username, email, department_code) VALUES ('admin_user', 'admin@org.com', 'IT');
INSERT INTO projects (project_name, manager_id, budget, status) VALUES ('Migration Alpha', 1, 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_description, assigned_user_id, estimated_hours) VALUES (1, 'Initial Schema Setup', 1, 10.5);
INSERT INTO project_tasks (project_id, task_description, assigned_user_id, estimated_hours) VALUES (1, 'Data Validation', 1, 20.0);
INSERT INTO project_tasks (project_id, task_description, assigned_user_id, estimated_hours) VALUES (1, 'User Mapping', 1, 5.25);
INSERT INTO project_tasks (project_id, task_description, assigned_user_id, estimated_hours) VALUES (1, 'Network Config', 1, 15.0);
INSERT INTO project_tasks (project_id, task_description, assigned_user_id, estimated_hours) VALUES (1, 'Security Review', 1, 8.0);
INSERT INTO project_tasks (project_id, task_description, assigned_user_id, estimated_hours) VALUES (1, 'Backup Logic', 1, 12.0);
INSERT INTO project_tasks (project_id, task_description, assigned_user_id, estimated_hours) VALUES (1, 'Frontend Hookup', 1, 40.0);
INSERT INTO project_tasks (project_id, task_description, assigned_user_id, estimated_hours) VALUES (1, 'API Integration', 1, 25.0);
INSERT INTO project_tasks (project_id, task_description, assigned_user_id, estimated_hours) VALUES (1, 'Log Aggregation', 1, 6.0);
INSERT INTO project_tasks (project_id, task_description, assigned_user_id, estimated_hours) VALUES (1, 'Cache Warming', 1, 4.0);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line1 TEXT;
ALTER TABLE users ADD COLUMN address_line2 TEXT;
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN state VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN contact_person VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_update_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN external_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_variance NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN billable_rate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN location_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN hardware_id VARCHAR(50);
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 1;
ALTER TABLE project_members ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN pref_language VARCHAR(10);
ALTER TABLE users ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE users ADD COLUMN timezone_offset INTEGER;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE users ADD COLUMN bio_text TEXT;
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE users ADD COLUMN security_answer_hash TEXT;
ALTER TABLE users ADD COLUMN mfa_secret VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN default_view VARCHAR(20);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE projects ADD COLUMN custom_json_data TEXT;
ALTER TABLE projects ADD COLUMN reporting_period VARCHAR(20);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN grant_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN oversight_committee_id INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_compliance_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN work_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN recurring_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN owner_team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN escalation_path TEXT;
ALTER TABLE project_tasks ADD COLUMN signoff_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN signoff_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN signoff_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN original_due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_modified_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sync_error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN integration_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN debug_trace TEXT;
ALTER TABLE project_tasks ADD COLUMN usage_frequency_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reference_url TEXT;
ALTER TABLE project_tasks ADD COLUMN client_feedback TEXT;
ALTER TABLE project_tasks ADD COLUMN internal_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN automated_test_run_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20)