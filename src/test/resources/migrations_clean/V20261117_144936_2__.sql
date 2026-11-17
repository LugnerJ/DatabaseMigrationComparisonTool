DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(30) DEFAULT 'contributor'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    assigned_to INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO system_users (username, email) VALUES ('dev_one', 'dev1@company.com');

INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Migration', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Database Optimization', 25000.00, 'pending');

INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Initial Setup', 'Initialize repository and CI/CD', 5);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Refactoring', 'Optimize database queries', 3);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;

ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN department VARCHAR(50);
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE system_users ADD COLUMN temp_token VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE project_members ADD COLUMN permission_level INTEGER;
ALTER TABLE task_comments ADD COLUMN revision_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_flag INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_impact NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE system_users ADD COLUMN avatar_url TEXT;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE project_members ADD COLUMN access_key VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN attachment_ref VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN review_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN tag_list TEXT;
ALTER TABLE system_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN manager_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE system_users ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN years_of_experience INTEGER;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN metadata_json TEXT;
ALTER TABLE project_assignments ADD COLUMN reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE system_users ADD COLUMN password_expiry DATE;
ALTER TABLE project_tasks ADD COLUMN bug_severity VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE project_members ADD COLUMN termination_date DATE;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE system_users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE user_profiles ADD COLUMN certification_list TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edited_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN log_reference VARCHAR(50);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE system_users ADD COLUMN session_timeout INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN project_access_group VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN version_id INTEGER;
ALTER TABLE projects ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE system_users ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN work_email VARCHAR(100);
ALTER TABLE project_members ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE projects ADD COLUMN platform_type VARCHAR(50);
ALTER TABLE system_users ADD COLUMN user_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN epic_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_access BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN file_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_ref VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_mode VARCHAR(20);
ALTER TABLE system_users ADD COLUMN preferred_theme VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN skills_list TEXT;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE task_comments ADD COLUMN auto_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN parent_assignment_id INTEGER;
ALTER TABLE projects ADD COLUMN is_active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN engagement_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN signature_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE system_users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN feature_flag VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN home_address TEXT;
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE task_comments ADD COLUMN last_modified_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN document_link TEXT;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN force_password_change BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN compliance_check_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_required BOOLEAN DEFAULT FALSE;