DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS app_admin;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users_profiles(id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users_profiles(id),
    due_date TIMESTAMP
);
CREATE ROLE app_user_role;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Design', 'DES');
INSERT INTO users_profiles (username, email, department_id) VALUES ('alice_dev', 'alice@example.com', 1);
INSERT INTO users_profiles (username, email, department_id) VALUES ('bob_des', 'bob@example.com', 2);
INSERT INTO projects (name, owner_id, budget, status) VALUES ('Database Migration', 1, 5000.00, 'in_progress');
INSERT INTO projects (name, owner_id, budget, status) VALUES ('UI Redesign', 2, 2500.00, 'planning');
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (1, 'Setup Schema', 1, 5);
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (1, 'Write Migrations', 1, 5);
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (2, 'Wireframes', 2, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (2, 'User Testing', 2, 2);
ALTER TABLE users_profiles ADD COLUMN internal_id VARCHAR(50) DEFAULT 'N/A';
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN budget_center_id VARCHAR(20) DEFAULT 'BC-000';
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100) DEFAULT 'Remote';
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'MEDIUM';
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN comment_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_tasks ADD COLUMN blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN sustainability_index INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_pattern VARCHAR(50);
ALTER TABLE departments ADD COLUMN headquarters_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE departments ADD COLUMN department_head_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN passport_reference VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users_profiles ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN building_id VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN desk_capacity INTEGER;
ALTER TABLE users_profiles ADD COLUMN skype_handle VARCHAR(50);
ALTER TABLE projects ADD COLUMN estimated_roi NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_day VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE departments ADD COLUMN operational_cost_center VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_terms_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN service_level_agreement VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE departments ADD COLUMN access_zone VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN employee_grade VARCHAR(10);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN power_consumption_level VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN internal_ranking INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN workspace_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN total_tasks_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN flag_color VARCHAR(20);
ALTER TABLE departments ADD COLUMN site_id VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automation_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE users_profiles ADD COLUMN badge_issue_date DATE;
ALTER TABLE projects ADD COLUMN cloud_resource_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN execution_environment VARCHAR(20)