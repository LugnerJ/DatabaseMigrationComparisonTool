DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences_data TEXT,
    internal_ref_code VARCHAR(50)
);
CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    manager_id INTEGER,
    budget_allocation NUMERIC(15, 2),
    headquarters_location VARCHAR(200),
    established_date DATE,
    department_code VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    project_description TEXT,
    allocated_hours INTEGER,
    compliance_required BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_description VARCHAR(100),
    joining_date DATE,
    weekly_hours_cap INTEGER,
    security_clearance_level INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(255),
    task_priority VARCHAR(20),
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_duration_minutes INTEGER,
    actual_duration_minutes INTEGER,
    notes TEXT,
    version_label VARCHAR(10)
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    log_level VARCHAR(20),
    actor_id INTEGER,
    action_performed VARCHAR(255),
    target_table VARCHAR(100),
    affected_row_id INTEGER,
    system_origin VARCHAR(100),
    debug_trace TEXT
);
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
ALTER TABLE user_profiles ADD COLUMN internal_metadata TEXT;
ALTER TABLE user_profiles ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN fallback_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN primary_role VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE company_departments ADD COLUMN site_manager_name VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE projects ADD COLUMN version_major INTEGER;
ALTER TABLE projects ADD COLUMN version_minor INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_trail_required BOOLEAN;
ALTER TABLE project_members ADD COLUMN skills_listed TEXT;
ALTER TABLE project_members ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN current_shift_start TIME;
ALTER TABLE project_members ADD COLUMN current_shift_end TIME;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN architect_ref_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE system_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN browser_info TEXT;
ALTER TABLE system_logs ADD COLUMN request_id UUID;
ALTER TABLE system_logs ADD COLUMN encrypted_payload TEXT;
INSERT INTO company_departments (dept_name, budget_allocation, department_code) VALUES ('Engineering', 500000.00, 'ENG');
INSERT INTO company_departments (dept_name, budget_allocation, department_code) VALUES ('Human Resources', 150000.00, 'HR');
INSERT INTO user_profiles (username, email, account_level) VALUES ('admin_user', 'admin@corp.internal', 10);
INSERT INTO user_profiles (username, email, account_level) VALUES ('staff_user', 'staff@corp.internal', 5);
INSERT INTO projects (project_name, dept_id, status, priority_level) VALUES ('Migration Project Alpha', 1, 'IN_PROGRESS', 1);
INSERT INTO project_tasks (project_id, task_name, task_priority) VALUES (1, 'Database Schema Setup', 'HIGH');
INSERT INTO system_logs (log_level, action_performed) VALUES ('INFO', 'Initial migration execution finished successfully');
COMMIT;