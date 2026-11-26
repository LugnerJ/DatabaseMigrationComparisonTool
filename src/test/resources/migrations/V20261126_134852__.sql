DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS dev_user;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP,
    bio TEXT,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_system(user_id),
    priority INTEGER,
    tags TEXT[],
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_system(user_id),
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);
INSERT INTO departments (name, code, location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, location) VALUES ('Human Resources', 'HR', 'Building B');
INSERT INTO users_system (username, email, dept_id, bio) VALUES ('jdoe', 'jdoe@example.com', 1, 'Senior Developer');
INSERT INTO users_system (username, email, dept_id, bio) VALUES ('asmith', 'asmith@example.com', 1, 'Junior Developer');
INSERT INTO projects (name, budget, owner_id, tags) VALUES ('Migration Project', 50000.00, 1, ARRAY['sql', 'postgres', 'backend']);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Initialize Database', 1, 8);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Configure Roles', 1, 4);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Schema Creation', 2, 16);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Write Procedures', 2, 20);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Unit Testing', 1, 10);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Integration Tests', 1, 12);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Documentation', 2, 5);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Security Review', 1, 6);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Cleanup', 2, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Deploy Stage', 1, 4);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Deploy Prod', 1, 4);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO dev_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO dev_user;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
UPDATE project_tasks SET complexity_score = 5 WHERE estimated_hours > 10;
UPDATE project_tasks SET complexity_score = 2 WHERE estimated_hours <= 10;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS status_label VARCHAR(50);
UPDATE projects SET status_label = 'IN_PROGRESS' WHERE active = TRUE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_id INTEGER REFERENCES users_system(user_id);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS employment_start DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_level INTEGER;
UPDATE project_members SET access_level = 1 WHERE role = 'Lead';
UPDATE project_members SET access_level = 2 WHERE role != 'Lead';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS git_repo_url TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_queue_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS skills TEXT[];
ALTER TABLE departments ADD COLUMN IF NOT EXISTS budget_cap NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS can_edit BOOLEAN DEFAULT TRUE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS slack_handle VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS last_activity TIMESTAMP;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category_tag VARCHAR(30);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS note TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS profile_color VARCHAR(7);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_estimate_days INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS team_lead_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS password_hash TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS office_floor INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_token TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS failed_attempts INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS has_budget_approval BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS manager_approval_timestamp TIMESTAMP;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS lockout_timestamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS floor_capacity INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS issue_tracker_link TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS reporting_to_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS contact_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS qa_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS contract_type VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS language_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS security_clearance_required BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS approval_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_reason TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS active_until DATE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS timezone_offset INTERVAL;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS department_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archieved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_received TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS project_alias VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS profile_picture_url TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS fax_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS kickoff_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reviewer_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS role_description TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS recovery_question TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS auto_close_after_days INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS seniority_level VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS current_project_id INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS room_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS launch_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS proxy_user_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS service_level_agreement VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS progress_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS billing_rate_multiplier NUMERIC(5, 2);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS session_timeout_minutes INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS maintenance_window VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_category VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS last_review_date DATE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS account_type VARCHAR(20)