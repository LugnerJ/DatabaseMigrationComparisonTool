DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS intern_user;

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    rank_level INT DEFAULT 1,
    last_login TIMESTAMP,
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INT,
    description TEXT,
    priority INT,
    category VARCHAR(50),
    compliance_required BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    severity VARCHAR(20),
    estimated_hours INT,
    actual_hours INT,
    tags VARCHAR(255),
    notes TEXT,
    external_ref_id VARCHAR(100)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL,
    comment_text TEXT,
    author_id INT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    is_flagged BOOLEAN DEFAULT FALSE,
    version_id INT DEFAULT 1
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    role_description VARCHAR(100),
    allocation_percent INT,
    start_date DATE,
    end_date DATE,
    reporting_to INT,
    is_lead BOOLEAN DEFAULT FALSE,
    cost_center VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON users TO analyst_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT, INSERT ON tasks TO intern_user;
GRANT SELECT, INSERT ON task_comments TO intern_user;
GRANT SELECT ON project_assignments TO intern_user;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN security_clearance_level INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN blocker_id INT;
ALTER TABLE tasks ADD COLUMN milestone_id INT;
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN sequence_order INT;
ALTER TABLE tasks ADD COLUMN created_by INT;
ALTER TABLE tasks ADD COLUMN updated_by INT;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INT;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN clearance_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN remote_work_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN equipment_issued BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN feedback_score INT;
ALTER TABLE project_assignments ADD COLUMN project_manager_id INT;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN last_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN next_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN assignment_uuid UUID DEFAULT gen_random_uuid();
ALTER TABLE project_assignments ADD COLUMN internal_rank INT;
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INT;
ALTER TABLE project_assignments ADD COLUMN access_level INT DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN session_token VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN encryption_key VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN key_rotation_date DATE;
ALTER TABLE project_assignments ADD COLUMN last_access_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN machine_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN operating_system VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN screen_resolution VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN connection_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN proxy_detected BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN bandwidth_usage BIGINT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN cache_hit_ratio NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN request_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN error_rate NUMERIC(5, 4);
ALTER TABLE project_assignments ADD COLUMN latency_ms INT;
ALTER TABLE project_assignments ADD COLUMN uptime_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN debug_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN logs_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN telemetry_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN auto_backup_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN storage_limit_gb INT;
ALTER TABLE project_assignments ADD COLUMN storage_used_gb NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN transfer_limit_gb INT;
ALTER TABLE project_assignments ADD COLUMN transfer_used_gb NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN feature_flags TEXT;
ALTER TABLE project_assignments ADD COLUMN trial_period_days INT;
ALTER TABLE project_assignments ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN renewal_date DATE;
ALTER TABLE project_assignments ADD COLUMN cancellation_date DATE;
ALTER TABLE project_assignments ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_address TEXT;
ALTER TABLE project_assignments ADD COLUMN contact_person VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN contact_phone VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN account_manager_id INT;
ALTER TABLE project_assignments ADD COLUMN sales_region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN industry_type VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN annual_revenue NUMERIC(20, 2);
ALTER TABLE project_assignments ADD COLUMN employee_count INT;
ALTER TABLE project_assignments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN notes_internal TEXT;
ALTER TABLE project_assignments ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN delete_on_date DATE;
ALTER TABLE project_assignments ADD COLUMN data_classification VARCHAR(50)