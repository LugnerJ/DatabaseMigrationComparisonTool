DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_units;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE organization_units (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    hierarchy_level INTEGER DEFAULT 1,
    parent_unit_id INTEGER
);
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    org_unit_id INTEGER REFERENCES organization_units(id),
    code VARCHAR(20) UNIQUE NOT NULL,
    description TEXT
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    date_of_birth DATE,
    address_line_1 VARCHAR(255),
    city VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'OPEN'
);
CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_trails (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    target_table VARCHAR(50),
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    log_entry TEXT,
    severity_level INTEGER,
    processed BOOLEAN DEFAULT FALSE
);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON organization_units TO application_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE ON users TO application_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO application_manager;
GRANT SELECT ON audit_trails TO data_analyst;
GRANT SELECT ON project_logs TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_project_dept ON projects(dept_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_audit_event ON audit_trails(event_type);
CREATE INDEX idx_logs_severity ON project_logs(severity_level);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE organization_units ADD COLUMN region_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE audit_trails ADD COLUMN old_value TEXT;
ALTER TABLE audit_trails ADD COLUMN new_value TEXT;
ALTER TABLE project_logs ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE task_assignments ADD COLUMN role_description TEXT;
ALTER TABLE users ADD COLUMN registration_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE organization_units ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE audit_trails ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN environment VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN status_flag VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE organization_units ADD COLUMN building_number INTEGER;
ALTER TABLE user_profiles ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE audit_trails ADD COLUMN error_code INTEGER;
ALTER TABLE project_logs ADD COLUMN error_stack TEXT;
ALTER TABLE task_assignments ADD COLUMN comments TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE organization_units ADD COLUMN floor_number INTEGER;
ALTER TABLE user_profiles ADD COLUMN country VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN completion_status VARCHAR(20);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE organization_units ADD COLUMN campus_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE audit_trails ADD COLUMN client_app_version VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE task_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_password_reset TIMESTAMP;
ALTER TABLE projects ADD COLUMN team_capacity INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE organization_units ADD COLUMN is_satellite BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE audit_trails ADD COLUMN user_agent TEXT;
ALTER TABLE project_logs ADD COLUMN log_category VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE organization_units ADD COLUMN latitude NUMERIC(9, 6);
ALTER TABLE user_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE audit_trails ADD COLUMN operation_hash VARCHAR(64);
ALTER TABLE project_logs ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE task_assignments ADD COLUMN vacation_overlap BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN location_id INTEGER;
ALTER TABLE organization_units ADD COLUMN longitude NUMERIC(9, 6);
ALTER TABLE user_profiles ADD COLUMN office_extension VARCHAR(10);
ALTER TABLE audit_trails ADD COLUMN debug_log TEXT;
ALTER TABLE project_logs ADD COLUMN node_id VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN billing_cycle_id INTEGER;
ALTER TABLE users ADD COLUMN account_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE organization_units ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(512);
ALTER TABLE audit_trails ADD COLUMN process_id INTEGER;
ALTER TABLE project_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN shift_id INTEGER;
ALTER TABLE users ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN floor_space_sqm INTEGER;
ALTER TABLE organization_units ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN request_method VARCHAR(10);
ALTER TABLE project_logs ADD COLUMN log_format VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE users ADD COLUMN marketing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN icebox_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE organization_units ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN preferred_name VARCHAR(100)