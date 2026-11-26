DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_accounts;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    salary INT,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT,
    status VARCHAR(50),
    managed_by_id INT REFERENCES employees(employee_id),
    department_id INT REFERENCES departments(department_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to_id INT REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    priority_level INT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    start_date DATE,
    end_date DATE
);
CREATE TABLE user_accounts (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    employee_id INT REFERENCES employees(employee_id),
    last_login TIMESTAMP,
    failed_attempts INT DEFAULT 0
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON tasks TO data_analyst_user;
GRANT SELECT ON task_comments TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT;
ALTER TABLE user_accounts ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN primary_role BOOLEAN DEFAULT TRUE;
ALTER TABLE user_accounts ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_office_address TEXT;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override NUMERIC(10, 2);
ALTER TABLE user_accounts ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_department_id INT REFERENCES departments(department_id);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN project_lead_notes TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INT REFERENCES tasks(task_id);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INT REFERENCES task_comments(comment_id);
ALTER TABLE project_assignments ADD COLUMN project_role_id INT;
ALTER TABLE user_accounts ADD COLUMN session_timeout_seconds INT DEFAULT 3600;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_by_id INT REFERENCES employees(employee_id);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE user_accounts ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN environmental_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_vision TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN override_manager_id INT REFERENCES employees(employee_id);
ALTER TABLE user_accounts ADD COLUMN security_question_one TEXT;
ALTER TABLE user_accounts ADD COLUMN security_answer_one TEXT;
ALTER TABLE departments ADD COLUMN iso_standard_compliance BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE user_accounts ADD COLUMN security_question_two TEXT;
ALTER TABLE user_accounts ADD COLUMN security_answer_two TEXT;
ALTER TABLE departments ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(1000);
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE tasks ADD COLUMN category_id INT;
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billing_department_id INT REFERENCES departments(department_id);
ALTER TABLE user_accounts ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN full_address TEXT;
ALTER TABLE projects ADD COLUMN project_website VARCHAR(2000);
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE task_comments ADD COLUMN last_modified_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE user_accounts ADD COLUMN email_notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN objective_description TEXT;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN encryption_key_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN tax_code VARCHAR(50);
ALTER TABLE user_accounts ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE departments ADD COLUMN office_floor INT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN expected_roi NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN quality_score INT;
ALTER TABLE task_comments ADD COLUMN source_application VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE user_accounts ADD COLUMN account_creation_ip VARCHAR(45);
ALTER TABLE departments ADD COLUMN maintenance_contact_id INT REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_cycle_months INT;
ALTER TABLE tasks ADD COLUMN time_spent_on_qc INT;
ALTER TABLE task_comments ADD COLUMN audit_log_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE user_accounts ADD COLUMN temporary_access_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN parking_availability BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN peer_review_id INT REFERENCES employees(employee_id);
ALTER TABLE task_comments ADD COLUMN metadata_json VARCHAR(4000);
ALTER TABLE project_assignments ADD COLUMN vacation_entitlement_hours INT;
ALTER TABLE user_accounts ADD COLUMN security_token_expiry TIMESTAMP;
ALTER TABLE departments ADD COLUMN cafeteria_access BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN work_permit_expiry DATE;
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE tasks ADD COLUMN completion_percentage INT;
ALTER TABLE task_comments ADD COLUMN moderation_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE user_accounts ADD COLUMN linked_social_account_id VARCHAR(255)