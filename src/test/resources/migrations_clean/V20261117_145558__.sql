DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'draft'
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100)
);
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_memberships TO app_user;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@internal.com');
INSERT INTO projects (project_name, owner_id, status) VALUES ('Initial Deployment', 1, 'active');
INSERT INTO tasks (project_id, task_title, priority) VALUES (1, 'Setup Database Structure', 10);
INSERT INTO tasks (project_id, task_title, priority) VALUES (1, 'Configure Networking', 5);
INSERT INTO tasks (project_id, task_title, priority) VALUES (1, 'Load Initial Data', 2);
INSERT INTO tasks (project_id, task_title, priority) VALUES (1, 'Verify User Roles', 8);
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Schema created successfully');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Firewall rules updated');
INSERT INTO task_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO project_memberships (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE users ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN internal_note TEXT;
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_memberships ADD COLUMN access_level INTEGER;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN automated_task BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(512);
ALTER TABLE projects ADD COLUMN archival_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN validation_required BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_deadline TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_memberships ADD COLUMN status_code VARCHAR(10);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN resource_allocation_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN batch_id VARCHAR(50);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN marketing_priority VARCHAR(20);
ALTER TABLE tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN technical_debt_ratio NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_control_status VARCHAR(20);
ALTER TABLE users ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN documentation_url VARCHAR(512);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE users ADD COLUMN active_status_since TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_week INTEGER;
ALTER TABLE users ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE projects ADD COLUMN vendor_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_category_code VARCHAR(20);
ALTER TABLE users ADD COLUMN work_hours_per_week INTEGER;
ALTER TABLE projects ADD COLUMN access_token VARCHAR(255);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE users ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_wiki_link VARCHAR(512);
ALTER TABLE tasks ADD COLUMN board_column_id INTEGER;
ALTER TABLE users ADD COLUMN biometric_id_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE tasks ADD COLUMN incident_report_id INTEGER;
ALTER TABLE users ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN encryption_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE users ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE tasks ADD COLUMN test_coverage_percentage NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN operational_cost NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN patch_version VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_unit_system VARCHAR(10);
ALTER TABLE projects ADD COLUMN sla_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE users ADD COLUMN terms_accepted_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN data_residency_region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN task_type_id INTEGER;