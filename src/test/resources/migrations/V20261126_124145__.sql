DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    joined_date DATE DEFAULT CURRENT_DATE,
    role_level INTEGER DEFAULT 1
);
CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    department_id INTEGER REFERENCES departments(id),
    is_lead BOOLEAN DEFAULT FALSE,
    hire_date DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Design', 'DES');
INSERT INTO users (username, email, department_id) VALUES ('admin_user', 'admin@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('dev_one', 'dev1@company.com', 1);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE team_members ADD COLUMN specialty VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(255);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE team_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(50);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE team_members ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN external_id VARCHAR(100);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE team_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN regional_code INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE team_members ADD COLUMN probation_end DATE;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE users ADD COLUMN security_clearance_id INTEGER;
ALTER TABLE team_members ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE tasks ADD COLUMN sub_tasks_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN signed_contract BOOLEAN;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE team_members ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN automation_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE team_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN quality_control_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN end_of_term_date DATE;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE users ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE team_members ADD COLUMN bonus_tier INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN;
ALTER TABLE task_comments ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE users ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE team_members ADD COLUMN project_history_count INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN original_due_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE users ADD COLUMN internal_notes TEXT;
ALTER TABLE team_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_notes TEXT;
ALTER TABLE tasks ADD COLUMN dependency_ids TEXT;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE departments ADD COLUMN is_public BOOLEAN;
ALTER TABLE users ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE team_members ADD COLUMN project_participation_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN review_cycle_months INTEGER;
ALTER TABLE tasks ADD COLUMN audit_log_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_review_required BOOLEAN;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE users ADD COLUMN primary_system_access BOOLEAN;
ALTER TABLE team_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(4, 2);
ALTER TABLE departments ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE users ADD COLUMN active_directory_guid VARCHAR(100);
ALTER TABLE team_members ADD COLUMN disciplinary_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE tasks ADD COLUMN effort_estimate_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN team_role_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_plan_url TEXT;
ALTER TABLE users ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE team_members ADD COLUMN last_promotion_date DATE;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE tasks ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_exists BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_admin_id INTEGER;
ALTER TABLE users ADD COLUMN status_code VARCHAR(20)