DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES users(user_id),
    department_code VARCHAR(10),
    is_billable BOOLEAN DEFAULT TRUE,
    location_region VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_status VARCHAR(50),
    task_type VARCHAR(50),
    complexity_level INTEGER,
    dependency_id INTEGER,
    notes TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    participation_percentage INTEGER
);
INSERT INTO users (username, email, department, job_title) VALUES ('admin_user', 'admin@company.com', 'IT', 'Administrator');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Alpha', 100000.00, 'Planning');
INSERT INTO project_tasks (task_name, estimated_hours) VALUES ('Initial Setup', 40);
INSERT INTO project_members (role_name, participation_percentage) VALUES ('Developer', 100);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN social_link_linkedin VARCHAR(255);
ALTER TABLE users ADD COLUMN social_link_github VARCHAR(255);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN manager_user_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_clearance_required INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_score FLOAT;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE project_members ADD COLUMN availability_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE project_members ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN skills_summary TEXT;
ALTER TABLE project_members ADD COLUMN internal_rank INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE project_members ADD COLUMN comment_field TEXT;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN parking_spot_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN office_building_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN desk_location_coords VARCHAR(50);
ALTER TABLE project_members ADD COLUMN floor_number INTEGER;
ALTER TABLE project_members ADD COLUMN entry_badge_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN contract_expiry_date DATE;
ALTER TABLE project_members ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN insurance_provider VARCHAR(255);
ALTER TABLE project_members ADD COLUMN medical_clearance_status BOOLEAN;
ALTER TABLE project_members ADD COLUMN travel_authorization_level INTEGER;
ALTER TABLE project_members ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE project_members ADD COLUMN home_office_setup_verified BOOLEAN;
ALTER TABLE project_members ADD COLUMN ip_address_whitelisted VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hardware_issued_list TEXT;
ALTER TABLE project_members ADD COLUMN software_license_access TEXT;
ALTER TABLE project_members ADD COLUMN group_membership_ids VARCHAR(255);
ALTER TABLE project_members ADD COLUMN preferred_notification_channel VARCHAR(50);
ALTER TABLE project_members ADD COLUMN daily_standup_time TIME;
ALTER TABLE project_members ADD COLUMN working_hours_start TIME;
ALTER TABLE project_members ADD COLUMN working_hours_end TIME;
ALTER TABLE project_members ADD COLUMN holiday_calendar_region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_on_call BOOLEAN;
ALTER TABLE project_members ADD COLUMN on_call_rotation_schedule VARCHAR(255);
ALTER TABLE project_members ADD COLUMN secondary_emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN profile_completion_score INTEGER;
ALTER TABLE project_members ADD COLUMN last_sync_timestamp TIMESTAMP;
ALTER TABLE project_members ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN archive_reason VARCHAR(255);
ALTER TABLE project_members ADD COLUMN custom_flags_bitmask INTEGER;
ALTER TABLE project_members ADD COLUMN signature_path VARCHAR(500)