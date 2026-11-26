DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_documents;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    user_role VARCHAR(50),
    preferred_language VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    status VARCHAR(50),
    priority_level INTEGER,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_user_id INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completion_percentage INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    task_description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    join_date DATE,
    member_role VARCHAR(100),
    access_level INTEGER
);

CREATE TABLE project_documents (
    document_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    document_name VARCHAR(255),
    file_path TEXT,
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    uploaded_by INTEGER REFERENCES users(user_id),
    version_number INTEGER,
    is_encrypted BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_documents TO data_analyst;

INSERT INTO users (username, email, user_role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, user_role) VALUES ('manager_user', 'manager@corp.com', 'manager');
INSERT INTO users (username, email, user_role) VALUES ('analyst_user', 'analyst@corp.com', 'analyst');

INSERT INTO projects (project_name, description, budget, status) VALUES ('Alpha', 'Core infrastructure', 100000, 'in-progress');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Beta', 'Database migration', 50000, 'planning');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Gamma', 'Cloud transition', 75000, 'active');

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Initial setup', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Testing phase', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Schema design', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (3, 'API Integration', 60);

INSERT INTO project_members (project_id, user_id, member_role) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, member_role) VALUES (1, 2, 'Editor');
INSERT INTO project_members (project_id, user_id, member_role) VALUES (2, 3, 'Viewer');

INSERT INTO project_documents (project_id, document_name, uploaded_by) VALUES (1, 'Specs.pdf', 1);
INSERT INTO project_documents (project_id, document_name, uploaded_by) VALUES (2, 'Schema.sql', 1);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN mailing_address TEXT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN badge_number INTEGER;
ALTER TABLE users ADD COLUMN seniority_level INTEGER;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE users ADD COLUMN remote_status BOOLEAN;
ALTER TABLE users ADD COLUMN contract_end_date DATE;
ALTER TABLE users ADD COLUMN salary_band VARCHAR(20);
ALTER TABLE users ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE users ADD COLUMN github_username VARCHAR(100);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE users ADD COLUMN is_locked BOOLEAN;
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER;
ALTER TABLE users ADD COLUMN last_password_reset TIMESTAMP;
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE users ADD COLUMN is_external BOOLEAN;
ALTER TABLE users ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE users ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE users ADD COLUMN team_id INTEGER;
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE users ADD COLUMN building_access_level INTEGER;
ALTER TABLE users ADD COLUMN is_manager BOOLEAN;
ALTER TABLE users ADD COLUMN region_id INTEGER;
ALTER TABLE users ADD COLUMN skills_list TEXT;
ALTER TABLE users ADD COLUMN certification_level INTEGER;
ALTER TABLE users ADD COLUMN training_status VARCHAR(50);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN birthday DATE;
ALTER TABLE users ADD COLUMN anniversary_date DATE;
ALTER TABLE users ADD COLUMN ip_address_whitelist TEXT;
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE users ADD COLUMN force_password_change BOOLEAN;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN public_key_fingerprint TEXT;
ALTER TABLE users ADD COLUMN audit_log_id INTEGER;
ALTER TABLE users ADD COLUMN hardware_id VARCHAR(100);
ALTER TABLE users ADD COLUMN software_license_key VARCHAR(255);
ALTER TABLE users ADD COLUMN data_access_scope VARCHAR(100);
ALTER TABLE users ADD COLUMN organization_unit VARCHAR(100);
ALTER TABLE users ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE users ADD COLUMN internal_rank INTEGER;
ALTER TABLE users ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE users ADD COLUMN health_check_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN preferred_notification_method VARCHAR(50);
ALTER TABLE users ADD COLUMN dashboard_layout_config TEXT;
ALTER TABLE users ADD COLUMN active_project_count INTEGER;
ALTER TABLE users ADD COLUMN total_hours_logged NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN overall_rating NUMERIC(3, 2);
ALTER TABLE users ADD COLUMN is_on_probation BOOLEAN;
ALTER TABLE users ADD COLUMN probation_end_date DATE;
ALTER TABLE users ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE users ADD COLUMN sick_days_remaining INTEGER;
ALTER TABLE users ADD COLUMN last_performance_review_date DATE;
ALTER TABLE users ADD COLUMN next_review_due_date DATE;
ALTER TABLE users ADD COLUMN mentor_id INTEGER;
ALTER TABLE users ADD COLUMN mentee_count INTEGER;
ALTER TABLE users ADD COLUMN team_lead_id INTEGER;
ALTER TABLE users ADD COLUMN budget_approval_limit INTEGER;
ALTER TABLE users ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE users ADD COLUMN assigned_office_desk VARCHAR(50);
ALTER TABLE users ADD COLUMN access_card_id VARCHAR(100);
ALTER TABLE users ADD COLUMN corporate_credit_card_id VARCHAR(100);
ALTER TABLE users ADD COLUMN fleet_vehicle_id VARCHAR(100);
ALTER TABLE users ADD COLUMN primary_project_id INTEGER;
ALTER TABLE users ADD COLUMN secondary_project_id INTEGER;
ALTER TABLE users ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE users ADD COLUMN compliance_training_status VARCHAR(50);
ALTER TABLE users ADD COLUMN conflict_of_interest_declaration BOOLEAN;
ALTER TABLE users ADD COLUMN agreement_signed_date DATE;
ALTER TABLE users ADD COLUMN ip_restriction_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN mfa_backup_code_used BOOLEAN;
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE users ADD COLUMN geo_location_tracking BOOLEAN;
ALTER TABLE users ADD COLUMN analytics_consent BOOLEAN;
ALTER TABLE users ADD COLUMN marketing_newsletter_consent BOOLEAN;
ALTER TABLE users ADD COLUMN data_sharing_consent BOOLEAN;
ALTER TABLE users ADD COLUMN profile_visibility_scope VARCHAR(50);
ALTER TABLE users ADD COLUMN bio_summary VARCHAR(500);
ALTER TABLE users ADD COLUMN profile_banner_url TEXT;
ALTER TABLE users ADD COLUMN personal_website_url TEXT;
ALTER TABLE users ADD COLUMN portfolio_url TEXT;
ALTER TABLE users ADD COLUMN professional_bio_url TEXT;
ALTER TABLE users ADD COLUMN is_hidden_from_directory BOOLEAN;
ALTER TABLE users ADD COLUMN primary_skill_tag VARCHAR(50);
ALTER TABLE users ADD COLUMN custom_fields_text TEXT;
ALTER TABLE users ADD COLUMN legacy_system_id VARCHAR(100)