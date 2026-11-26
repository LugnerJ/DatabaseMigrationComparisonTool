DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS reporting_user_01;
CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(150),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    security_level INTEGER DEFAULT 1
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);
CREATE TABLE department_employees (
    emp_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    assigned_user_id INTEGER REFERENCES users(user_id),
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (dept_name, budget, location_code) VALUES ('Engineering', 500000.00, 'NYC');
INSERT INTO departments (dept_name, budget, location_code) VALUES ('Marketing', 250000.00, 'SFO');
INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Admin');
INSERT INTO users (username, email, full_name) VALUES ('dev_user', 'dev@corp.com', 'Developer User');
INSERT INTO projects (project_id, project_name, start_date, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Setup VPC', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Configure RDS', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Audit Security', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Final Review', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Deploy App', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Migrate DB', 12);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'DNS Swap', 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Backup Files', 8);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Monitor Metrics', 24);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Scale Resources', 6);
GRANT SELECT, INSERT, UPDATE ON users TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user_01;
GRANT SELECT ON departments TO reporting_user_01;
GRANT SELECT ON department_employees TO reporting_user_01;
GRANT SELECT ON projects TO reporting_user_01;
GRANT SELECT ON project_tasks TO reporting_user_01;
GRANT SELECT ON project_assignments TO reporting_user_01;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN temporary_token VARCHAR(64);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN office_address VARCHAR(255);
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN signature_data TEXT;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE users ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN medical_notes TEXT;
ALTER TABLE users ADD COLUMN clearance_level INTEGER;
ALTER TABLE users ADD COLUMN project_lead_role BOOLEAN;
ALTER TABLE users ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE users ADD COLUMN performance_rating INTEGER;
ALTER TABLE users ADD COLUMN education_level VARCHAR(50);
ALTER TABLE users ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE users ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN mobile_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE users ADD COLUMN slack_handle VARCHAR(50);
ALTER TABLE users ADD COLUMN github_handle VARCHAR(50);
ALTER TABLE users ADD COLUMN jira_username VARCHAR(50);
ALTER TABLE users ADD COLUMN aws_iam_arn VARCHAR(255);
ALTER TABLE users ADD COLUMN k8s_namespace VARCHAR(50);
ALTER TABLE users ADD COLUMN vpn_status BOOLEAN;
ALTER TABLE users ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE users ADD COLUMN is_locked BOOLEAN;
ALTER TABLE users ADD COLUMN lockout_time TIMESTAMP;
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER;
ALTER TABLE users ADD COLUMN password_reset_required BOOLEAN;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN mfa_secret VARCHAR(100);
ALTER TABLE users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE users ADD COLUMN audit_trail_group VARCHAR(50);
ALTER TABLE users ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE users ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE users ADD COLUMN years_experience INTEGER;
ALTER TABLE users ADD COLUMN manager_user_id INTEGER;
ALTER TABLE users ADD COLUMN profile_summary TEXT;
ALTER TABLE users ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE users ADD COLUMN display_color VARCHAR(10);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN notifications_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN email_frequency VARCHAR(20);
ALTER TABLE users ADD COLUMN marketing_opt_in BOOLEAN;
ALTER TABLE users ADD COLUMN partner_id INTEGER;
ALTER TABLE users ADD COLUMN vendor_id INTEGER;
ALTER TABLE users ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE users ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE users ADD COLUMN sso_provider VARCHAR(50);
ALTER TABLE users ADD COLUMN sso_id VARCHAR(100);
ALTER TABLE users ADD COLUMN account_type VARCHAR(20);
ALTER TABLE users ADD COLUMN is_vendor_user BOOLEAN;
ALTER TABLE users ADD COLUMN is_external_auditor BOOLEAN;
ALTER TABLE users ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN internal_tags TEXT;
ALTER TABLE users ADD COLUMN flag_status VARCHAR(20);
ALTER TABLE users ADD COLUMN workflow_status VARCHAR(20);
ALTER TABLE users ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE users ADD COLUMN expiration_date TIMESTAMP;
ALTER TABLE users ADD COLUMN created_by VARCHAR(50);
ALTER TABLE users ADD COLUMN modified_by VARCHAR(50);
ALTER TABLE users ADD COLUMN version_number INTEGER;
ALTER TABLE users ADD COLUMN record_hash VARCHAR(64);
ALTER TABLE users ADD COLUMN encrypted_private_key TEXT;
ALTER TABLE users ADD COLUMN public_key_fingerprint VARCHAR(100);
ALTER TABLE users ADD COLUMN hardware_token_serial VARCHAR(50);
ALTER TABLE users ADD COLUMN bio_data_hash VARCHAR(64);
ALTER TABLE users ADD COLUMN license_key VARCHAR(100);
ALTER TABLE users ADD COLUMN hardware_id VARCHAR(100);
ALTER TABLE users ADD COLUMN operating_system VARCHAR(50);
ALTER TABLE users ADD COLUMN browser_version VARCHAR(100);
ALTER TABLE users ADD COLUMN device_name VARCHAR(100);
ALTER TABLE users ADD COLUMN gps_coordinates VARCHAR(50);
ALTER TABLE users ADD COLUMN last_known_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN registration_source VARCHAR(50);
ALTER TABLE users ADD COLUMN referral_code VARCHAR(20);
ALTER TABLE users ADD COLUMN discount_tier INTEGER;
ALTER TABLE users ADD COLUMN credit_limit NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN outstanding_balance NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN auto_pay_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE users ADD COLUMN billing_address VARCHAR(255);
ALTER TABLE users ADD COLUMN shipping_address VARCHAR(255);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE users ADD COLUMN alternate_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN social_security_last4 VARCHAR(4);
ALTER TABLE users ADD COLUMN gender VARCHAR(10);
ALTER TABLE users ADD COLUMN ethnicity VARCHAR(50);
ALTER TABLE users ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE users ADD COLUMN disability_status BOOLEAN;
ALTER TABLE users ADD COLUMN work_authorization VARCHAR(50);
ALTER TABLE users ADD COLUMN citizenship_status VARCHAR(50)