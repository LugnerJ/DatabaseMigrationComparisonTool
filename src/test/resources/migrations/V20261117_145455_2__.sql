DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    location TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    first_name TEXT,
    last_name TEXT,
    role_level INTEGER DEFAULT 1,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status TEXT DEFAULT 'pending'
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 0,
    owner_id INTEGER REFERENCES users(id),
    category TEXT
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT,
    hours_allocated INTEGER,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_label TEXT,
    complexity_score INTEGER,
    feedback_notes TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Marketing', 'MKT', 'Building B', 250000.00);
INSERT INTO users (username, email, first_name, last_name, role_level, hire_date, department_id) VALUES ('alice_dev', 'alice@company.com', 'Alice', 'Smith', 2, '2023-01-15', 1);
INSERT INTO users (username, email, first_name, last_name, role_level, hire_date, department_id) VALUES ('bob_mgr', 'bob@company.com', 'Bob', 'Jones', 3, '2022-05-20', 1);
INSERT INTO projects (name, description, start_date, end_date, status, priority, owner_id) VALUES ('Core System Upgrade', 'Refactoring the legacy backend', '2024-01-01', '2024-06-01', 'active', 10, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, priority_label, complexity_score) VALUES (1, 'Database Schema Migration', 1, '2024-02-01 17:00:00+00', FALSE, 'High', 8);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, priority_label, complexity_score) VALUES (1, 'Documentation Update', 1, '2024-02-15 17:00:00+00', FALSE, 'Medium', 3);
INSERT INTO project_members (project_id, user_id, role_description, hours_allocated) VALUES (1, 1, 'Senior Developer', 160);
INSERT INTO project_members (project_id, user_id, role_description, hours_allocated) VALUES (1, 2, 'Project Lead', 80);
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_mail_stop TEXT;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN office_building TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN task_tag TEXT;
ALTER TABLE departments ADD COLUMN department_head_email TEXT;
ALTER TABLE users ADD COLUMN access_code UUID DEFAULT gen_random_uuid();
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE departments ADD COLUMN regional_code TEXT;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN deployment_url TEXT;
ALTER TABLE project_tasks ADD COLUMN error_log_path TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN preferred_language TEXT DEFAULT 'en';
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_subtask BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN secondary_budget_source TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_signature TEXT;
ALTER TABLE departments ADD COLUMN hr_contact_email TEXT;
ALTER TABLE users ADD COLUMN timezone TEXT DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN project_type TEXT;
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE users ADD COLUMN last_login_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN environment_type TEXT;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN sector_code TEXT;
ALTER TABLE users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN ticket_id TEXT;
ALTER TABLE departments ADD COLUMN reporting_line TEXT;
ALTER TABLE users ADD COLUMN profile_picture_path TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_code TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE users ADD COLUMN session_timeout_mins INTEGER DEFAULT 30;
ALTER TABLE projects ADD COLUMN external_id TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN cost_center_id TEXT;
ALTER TABLE users ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN validation_result TEXT;
ALTER TABLE departments ADD COLUMN facility_code TEXT;
ALTER TABLE users ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;