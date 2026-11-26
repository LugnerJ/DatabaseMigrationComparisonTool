DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE profiles (
    profile_id INT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    owner_id INT NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (owner_id) REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    estimated_hours INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE task_assignments (
    assignment_id INT PRIMARY KEY,
    task_id INT NOT NULL,
    user_id INT NOT NULL,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT,
    FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE project_memberships (
    membership_id INT PRIMARY KEY,
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    access_level VARCHAR(50) DEFAULT 'viewer',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON TABLE users TO app_user_read;
GRANT SELECT ON TABLE profiles TO app_user_read;
GRANT SELECT ON TABLE projects TO app_user_read;
GRANT SELECT ON TABLE tasks TO app_user_read;
GRANT SELECT ON TABLE task_assignments TO app_user_read;
GRANT SELECT ON TABLE project_memberships TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON TABLE users TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON TABLE profiles TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON TABLE task_assignments TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON TABLE project_memberships TO app_user_write;

INSERT INTO users (user_id, username, email) VALUES (1, 'admin', 'admin@system.local');
INSERT INTO profiles (profile_id, user_id, first_name, last_name) VALUES (1, 1, 'System', 'Admin');
INSERT INTO projects (project_id, owner_id, project_name, budget) VALUES (1, 1, 'Migration Project', 10000.00);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE projects ADD COLUMN department_code VARCHAR(10);
ALTER TABLE profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE profiles ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN terms_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN milestone_count INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE project_memberships ADD COLUMN approved_by INT;
ALTER TABLE task_assignments ADD COLUMN workload_percent INT;
ALTER TABLE users ADD COLUMN secret_question TEXT;
ALTER TABLE profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE tasks ADD COLUMN parent_task_id INT;
ALTER TABLE users ADD COLUMN failed_login_count INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN social_links TEXT;
ALTER TABLE tasks ADD COLUMN category_id INT;
ALTER TABLE project_memberships ADD COLUMN expiry_date DATE;
ALTER TABLE task_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN location_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE users ADD COLUMN lockout_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_memberships ADD COLUMN status_code INT;
ALTER TABLE task_assignments ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE profiles ADD COLUMN linkedin_id VARCHAR(100);
ALTER TABLE users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE tasks ADD COLUMN resolution_code VARCHAR(10);
ALTER TABLE project_memberships ADD COLUMN department_id INT;
ALTER TABLE task_assignments ADD COLUMN assignment_duration_days INT;
ALTER TABLE users ADD COLUMN security_level INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_level INT;
ALTER TABLE profiles ADD COLUMN office_location VARCHAR(50);
ALTER TABLE users ADD COLUMN session_timeout_minutes INT DEFAULT 30;
ALTER TABLE projects ADD COLUMN steering_committee_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_memberships ADD COLUMN billing_code VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN resource_cost_per_hour NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimation_method VARCHAR(50);
ALTER TABLE profiles ADD COLUMN employee_id VARCHAR(20);
ALTER TABLE users ADD COLUMN verification_token VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_id INT;
ALTER TABLE tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE project_memberships ADD COLUMN role_id INT;
ALTER TABLE task_assignments ADD COLUMN availability_percent INT;
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN impact_score INT;
ALTER TABLE profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_memberships ADD COLUMN access_granted_at TIMESTAMP;
ALTER TABLE task_assignments ADD COLUMN task_status_when_assigned VARCHAR(20);
ALTER TABLE users ADD COLUMN is_service_account BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE profiles ADD COLUMN time_off_balance INT;
ALTER TABLE users ADD COLUMN user_group_id INT;
ALTER TABLE projects ADD COLUMN fiscal_year INT;
ALTER TABLE tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE project_memberships ADD COLUMN last_accessed_at TIMESTAMP;
ALTER TABLE task_assignments ADD COLUMN actual_hours_spent INT;
ALTER TABLE users ADD COLUMN registration_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE profiles ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN audit_trail_id INT;
ALTER TABLE projects ADD COLUMN tenant_id INT;
ALTER TABLE tasks ADD COLUMN business_value_score INT;
ALTER TABLE project_memberships ADD COLUMN termination_date DATE;
ALTER TABLE task_assignments ADD COLUMN handover_to_user_id INT;
ALTER TABLE users ADD COLUMN profile_picture_id INT;
ALTER TABLE projects ADD COLUMN risk_rating INT;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE profiles ADD COLUMN skills_summary TEXT;
ALTER TABLE users ADD COLUMN session_id_hash VARCHAR(255)