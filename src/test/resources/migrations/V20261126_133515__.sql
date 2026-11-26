DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_readonly;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_bio TEXT,
    phone_number VARCHAR(20),
    department_code VARCHAR(10),
    employment_date DATE,
    salary_grade INTEGER,
    office_location VARCHAR(50),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_service INTEGER,
    certification_level VARCHAR(50),
    primary_language VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    manager_id INTEGER,
    description TEXT,
    priority_level INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE,
    client_name VARCHAR(150),
    contract_ref VARCHAR(100),
    region_code VARCHAR(5),
    currency_code VARCHAR(3),
    milestone_count INTEGER,
    is_archived BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_date DATE,
    weekly_hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level VARCHAR(20),
    notes TEXT,
    reports_to_user_id INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255),
    task_description TEXT,
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    status VARCHAR(50),
    complexity_score INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocker_reason TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_type VARCHAR(50),
    tags TEXT,
    qa_required BOOLEAN DEFAULT TRUE,
    supervisor_id INTEGER,
    version_number INTEGER,
    last_modified_by INTEGER
);

GRANT SELECT, INSERT, UPDATE ON users TO app_user_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_admin;
GRANT SELECT ON users TO app_user_readonly;
GRANT SELECT ON projects TO app_user_readonly;
GRANT SELECT ON project_members TO app_user_readonly;
GRANT SELECT ON project_tasks TO app_user_readonly;

ALTER TABLE users ADD COLUMN social_security_hash VARCHAR(256);
ALTER TABLE users ADD COLUMN internal_rank INTEGER;
ALTER TABLE users ADD COLUMN performance_rating FLOAT;
ALTER TABLE users ADD COLUMN preferred_timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN system_access_token VARCHAR(500);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_expiry_date DATE;
ALTER TABLE users ADD COLUMN reset_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN kpi_target_value NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN technical_debt_level INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_window_start TIMESTAMP;
ALTER TABLE projects ADD COLUMN maintenance_window_end TIMESTAMP;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automation_script_ref VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN priority_weight FLOAT;
ALTER TABLE project_tasks ADD COLUMN review_cycle_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log_ref VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN training_status_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN vacation_overlap_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN billing_rate_multiplier FLOAT;
ALTER TABLE project_members ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN physical_access_card_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN performance_review_date DATE;
ALTER TABLE project_members ADD COLUMN department_head_id INTEGER;