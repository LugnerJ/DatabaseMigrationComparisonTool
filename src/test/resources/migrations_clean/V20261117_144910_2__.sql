DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_worker;
CREATE USER service_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    office_location VARCHAR(255)
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    bio TEXT,
    phone_number VARCHAR(20),
    employment_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2) DEFAULT 0.00,
    project_lead_id INTEGER REFERENCES users_profiles(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to_user_id INTEGER REFERENCES users_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'open',
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP,
    is_blocking BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE ON departments TO service_worker;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_worker;
GRANT SELECT, INSERT, UPDATE ON projects TO service_worker;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_worker;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_worker;
INSERT INTO departments (name, code, budget, manager_name) VALUES ('Engineering', 'ENG', 1000000.00, 'Alice');
INSERT INTO departments (name, code, budget, manager_name) VALUES ('Human Resources', 'HR', 200000.00, 'Bob');
INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('jdoe', 'jdoe@example.com', 'John', 'Doe', 1);
INSERT INTO projects (project_name, description, start_date, department_id) VALUES ('Alpha Phase', 'Development of the core module', '2023-01-01', 1);
INSERT INTO project_tasks (project_id, assigned_to_user_id, task_title, status) VALUES (1, 1, 'Database Schema Design', 'in_progress');
INSERT INTO project_tasks (project_id, assigned_to_user_id, task_title, status) VALUES (1, 1, 'API Implementation', 'pending');
INSERT INTO project_tasks (project_id, assigned_to_user_id, task_title, status) VALUES (1, 1, 'Security Review', 'pending');
ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN hours_contributed INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN access_level VARCHAR(50) DEFAULT 'standard';
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN department_head_id INTEGER REFERENCES users_profiles(user_id);
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_members ADD COLUMN exit_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE users_profiles ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN external_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE projects ADD COLUMN project_owner_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_contact_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN team_alias VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_factor FLOAT DEFAULT 1.0;
ALTER TABLE projects ADD COLUMN review_cycle_days INTEGER DEFAULT 30;
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN home_address TEXT;
ALTER TABLE project_members ADD COLUMN vacation_approval_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN governance_board_id INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE users_profiles ADD COLUMN certifications_list TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE projects ADD COLUMN closure_summary TEXT;
ALTER TABLE departments ADD COLUMN storage_location VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN manager_approval_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE departments ADD COLUMN sustainability_index INTEGER;
ALTER TABLE users_profiles ADD COLUMN skill_tags TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN staging_server_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN internal_governance_policy TEXT;
ALTER TABLE users_profiles ADD COLUMN office_room_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN onboarding_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_notes TEXT;
ALTER TABLE projects ADD COLUMN production_server_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN archive_period_months INTEGER DEFAULT 12;
ALTER TABLE users_profiles ADD COLUMN manager_employee_id INTEGER;
ALTER TABLE project_members ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_verification_user_id INTEGER REFERENCES users_profiles(user_id)