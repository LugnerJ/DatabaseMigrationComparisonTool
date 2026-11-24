DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_editor;
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE,
    department VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    milestone_name VARCHAR(200) NOT NULL,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    assigned_user_id INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role_assigned VARCHAR(50)
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, UPDATE ON system_users, user_profiles, projects, project_milestones, project_tasks, task_comments, project_assignments TO app_editor;
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO system_users (username, email) VALUES ('editor_user', 'editor@example.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Deployment', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Research', 25000.50, 'planned');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Phase 1 Completion', '2024-12-31');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Phase 2 Testing', '2025-06-01');
INSERT INTO project_tasks (milestone_id, task_title, priority, estimated_hours) VALUES (1, 'Database Schema Design', 1, 40);
INSERT INTO project_tasks (milestone_id, task_title, priority, estimated_hours) VALUES (1, 'API Endpoint Implementation', 2, 80);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial schema looks good.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Wait, check the normalization levels.');
INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (1, 1, 'Project Manager');
INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (1, 2, 'Lead Developer');
ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN joined_at DATE DEFAULT CURRENT_DATE;
ALTER TABLE system_users ADD COLUMN authentication_method VARCHAR(20) DEFAULT 'password';
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN sequence_order INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20) DEFAULT 'read';
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(5) DEFAULT 'en';
ALTER TABLE user_profiles ADD COLUMN social_security_hash VARCHAR(128);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN budget_allocated NUMERIC(12,2);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE project_assignments ADD COLUMN manager_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE system_users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN author_ip_address VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE system_users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(10) DEFAULT 'public';
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN linked_in_profile VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN project_cost_center VARCHAR(50);
ALTER TABLE system_users ADD COLUMN user_timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE user_profiles ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE projects ADD COLUMN annual_review_date DATE;
ALTER TABLE project_milestones ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN flags INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_milestone_task BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN password_policy_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN preferred_theme VARCHAR(20) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE system_users ADD COLUMN account_expiry_date DATE;
ALTER TABLE user_profiles ADD COLUMN bio_extended TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_milestones ADD COLUMN actual_end_date DATE;
ALTER TABLE task_comments ADD COLUMN hidden_by_moderator BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN cost_code_id VARCHAR(20);
ALTER TABLE system_users ADD COLUMN organization_unit_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN project_tags TEXT[];
ALTER TABLE project_milestones ADD COLUMN phase_id INTEGER;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN verification_method VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_notes TEXT;
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN dependencies TEXT[];
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER REFERENCES task_comments(comment_id);
ALTER TABLE project_tasks ADD COLUMN verification_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN force_password_reset BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN passport_number_hash VARCHAR(128);
ALTER TABLE projects ADD COLUMN project_color_code VARCHAR(7);
ALTER TABLE project_milestones ADD COLUMN milestone_priority VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE project_tasks ADD COLUMN effort_units VARCHAR(10) DEFAULT 'hours';
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE system_users ADD COLUMN last_access_ip VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN secondary_emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN regulatory_compliance_req VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN archived_date DATE;
ALTER TABLE project_assignments ADD COLUMN bonus_tier VARCHAR(10);
ALTER TABLE system_users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN work_from_home_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_billing_code VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN sign_off_user_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE task_comments ADD COLUMN thread_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN skill_level_evaluated VARCHAR(20);
ALTER TABLE system_users ADD COLUMN MFA_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN keyboard_layout VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN validation_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN reply_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN issue_reference_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN security_role_id VARCHAR(10)