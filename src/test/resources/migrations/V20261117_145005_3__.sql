DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS report_viewer;
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);
CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    profile_data JSON
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_auth(id),
    status VARCHAR(50),
    priority INTEGER,
    tags TEXT[]
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_auth(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES users_auth(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    complexity_level INTEGER
);
INSERT INTO departments (name, code, budget, location) VALUES ('Engineering', 'ENG-01', 500000.00, 'Building A');
INSERT INTO departments (name, code, budget, location) VALUES ('Marketing', 'MKT-01', 250000.00, 'Building B');
INSERT INTO users_auth (username, email, dept_id, is_admin) VALUES ('admin_user', 'admin@corp.com', 1, TRUE);
INSERT INTO users_auth (username, email, dept_id) VALUES ('dev_user', 'dev@corp.com', 1);
INSERT INTO projects (title, description, status, priority) VALUES ('Cloud Migration', 'Migrate all data to cloud', 'IN_PROGRESS', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Setup VPC', 2, 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Database Auth', 2, 15);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE users_auth ALTER COLUMN username SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN role SET NOT NULL;
ALTER TABLE users_auth ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_by_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE users_auth ADD COLUMN preferences JSON;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE users_auth ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN team_size INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_date DATE;
ALTER TABLE departments ADD COLUMN active_date DATE;
ALTER TABLE users_auth ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE users_auth ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN overhead_rate NUMERIC(5, 2);
ALTER TABLE users_auth ADD COLUMN skill_set TEXT[];
ALTER TABLE projects ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE users_auth ADD COLUMN office_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_code VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE users_auth ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN business_hours VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN access_key VARCHAR(255);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resolution_time INTERVAL;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users_auth ADD COLUMN secret_question TEXT;
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN log_entry TEXT;
ALTER TABLE departments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE users_auth ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN release_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verified_by_id INTEGER;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE users_auth ADD COLUMN account_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN source_branch VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN login_history TEXT;
ALTER TABLE projects ADD COLUMN auto_archive BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN staging_ready BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN session_timeout INTEGER DEFAULT 3600;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN environment_config TEXT;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE users_auth ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN utility_cost NUMERIC(10, 2);
ALTER TABLE users_auth ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE users_auth ADD COLUMN MFA_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_type_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN data_checksum VARCHAR(64);
ALTER TABLE departments ADD COLUMN parking_spots INTEGER;
ALTER TABLE users_auth ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20)