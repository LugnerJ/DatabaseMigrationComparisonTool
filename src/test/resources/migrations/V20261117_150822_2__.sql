DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    full_name VARCHAR(200),
    bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    CONSTRAINT fk_owner FOREIGN KEY (owner_id) REFERENCES app_users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user_member FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_user FOREIGN KEY (assigned_to) REFERENCES app_users(user_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON app_users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON app_users TO project_viewer;
GRANT SELECT ON user_profiles TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_members TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO user_profiles (user_id, full_name) VALUES (1, 'System Administrator');
INSERT INTO projects (owner_id, project_name, start_date) VALUES (1, 'Alpha Project', CURRENT_DATE);
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Initial Setup');

INSERT INTO app_users (username, email) VALUES ('manager_user', 'manager@example.com');
INSERT INTO app_users (username, email) VALUES ('viewer_user', 'viewer@example.com');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Observer');

INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Documentation', 2);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Review', 3);

ALTER TABLE app_users ADD COLUMN IF NOT EXISTS phone_verification BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS address TEXT;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS nickname VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER DEFAULT 0;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(255);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS avatar_url VARCHAR(500);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS two_fa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependencies VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_handle VARCHAR(100);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS subscription_plan VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_notes TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS employment_status VARCHAR(50);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS referral_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS department VARCHAR(100);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS ip_restriction VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS security_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_status VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS security_question VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_estimate_type VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(100);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS delivery_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS validation_required BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS nationality VARCHAR(50);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS temp_token VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS final_deadline DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sub_task_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS job_title VARCHAR(100);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS performance_rating INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS skills VARCHAR(500);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS force_pw_reset BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS user_preferences TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_owner_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS personal_website VARCHAR(200);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS account_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automated_test_run BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS education_level VARCHAR(50);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS salt_value VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_log_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS certification_list VARCHAR(500);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS resource_allocated_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_level VARCHAR(20)