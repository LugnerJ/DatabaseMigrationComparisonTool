DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance INTEGER DEFAULT 0,
    department_code VARCHAR(10),
    emergency_contact VARCHAR(100),
    preferred_language VARCHAR(5) DEFAULT 'en'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget INTEGER,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER DEFAULT 1,
    project_lead_id INTEGER,
    client_name VARCHAR(255),
    documentation_url VARCHAR(500),
    is_internal BOOLEAN DEFAULT FALSE,
    tags VARCHAR(100)[]
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP,
    created_by_id INTEGER,
    task_type VARCHAR(50),
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    milestone_name VARCHAR(100),
    notes TEXT,
    qa_passed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    assigned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_primary BOOLEAN DEFAULT TRUE
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO application_user;

GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON task_assignments TO reporting_user;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN public_profile BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN training_status VARCHAR(50);
ALTER TABLE users ADD COLUMN certifications TEXT;
ALTER TABLE users ADD COLUMN employee_id VARCHAR(20);

ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_notes TEXT;
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN archive_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE projects ADD COLUMN secondary_lead_id INTEGER;

ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_level INTEGER;
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_group VARCHAR(50);
ALTER TABLE tasks ADD COLUMN code_repository_path VARCHAR(255);
ALTER TABLE tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE tasks ADD COLUMN incident_priority INTEGER;
ALTER TABLE tasks ADD COLUMN automation_script_link VARCHAR(255);

ALTER TABLE project_members ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN reporting_line VARCHAR(50);
ALTER TABLE project_members ADD COLUMN weekly_capacity_hours INTEGER;
ALTER TABLE project_members ADD COLUMN skill_tags TEXT;
ALTER TABLE project_members ADD COLUMN performance_rating FLOAT;
ALTER TABLE project_members ADD COLUMN project_clearance_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_members ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;

ALTER TABLE task_assignments ADD COLUMN estimated_start_time TIMESTAMP;
ALTER TABLE task_assignments ADD COLUMN actual_finish_time TIMESTAMP;
ALTER TABLE task_assignments ADD COLUMN task_phase VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN manager_approval_status BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN work_location_type VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN hardware_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN peer_feedback_score INTEGER;
ALTER TABLE task_assignments ADD COLUMN task_reassignment_reason TEXT;
ALTER TABLE task_assignments ADD COLUMN archived_entry BOOLEAN DEFAULT FALSE;