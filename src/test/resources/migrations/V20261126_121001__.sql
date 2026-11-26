DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data TEXT,
    phone_number VARCHAR(50),
    department VARCHAR(100),
    job_title VARCHAR(100),
    office_location VARCHAR(100),
    bio TEXT,
    timezone VARCHAR(50),
    language_pref VARCHAR(10),
    salary_grade INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    client_name VARCHAR(255),
    priority_level INTEGER,
    status_code VARCHAR(20),
    manager_id INTEGER REFERENCES users(user_id),
    category VARCHAR(100),
    is_confidential BOOLEAN DEFAULT FALSE,
    external_ref_id VARCHAR(100),
    audit_log TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_order INTEGER,
    dependency_task_id INTEGER,
    tags TEXT,
    notes TEXT,
    attachment_path TEXT,
    updated_at TIMESTAMP
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_level INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT,
    contact_email VARCHAR(255),
    access_token VARCHAR(255),
    is_archived BOOLEAN DEFAULT FALSE,
    last_reviewed TIMESTAMP,
    internal_id UUID DEFAULT gen_random_uuid(),
    status_flag CHAR(1),
    meta_info TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
ALTER TABLE users ADD COLUMN IF NOT EXISTS middle_name VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS hire_date DATE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS termination_date DATE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS skill_set TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS preferred_name VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS security_clearance VARCHAR(50);
ALTER TABLE users ADD COLUMN IF NOT EXISTS remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS laptop_serial VARCHAR(100);
ALTER TABLE users ADD COLUMN IF NOT EXISTS office_room_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS next_milestone_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS repository_url TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS sprint_duration_weeks INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS has_external_contractors BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS security_rating VARCHAR(20);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS reviewer_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS feedback_received TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS verification_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS recurring_schedule VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS automated_test_result TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dev_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS deployment_target VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS training_completed_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS shadow_user_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS vacation_start_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS vacation_end_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS supervisor_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS primary_language VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS secondary_language VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS home_address TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS zip_code VARCHAR(20);
INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO projects (project_name, budget) VALUES ('System Migration', 50000.00);
INSERT INTO tasks (title, assigned_user_id) VALUES ('Initial Setup', 1);
INSERT INTO project_members (project_id, user_id) VALUES (1, 1)