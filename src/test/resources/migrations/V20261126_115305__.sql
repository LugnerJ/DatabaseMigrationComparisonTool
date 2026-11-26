DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    preferences_theme VARCHAR(50) DEFAULT 'dark',
    profile_bio TEXT,
    phone_number VARCHAR(20),
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER DEFAULT 1,
    department_code VARCHAR(10),
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'todo',
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    created_by INTEGER REFERENCES users(user_id),
    severity VARCHAR(20) DEFAULT 'medium'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
INSERT INTO users (username, email, profile_bio) VALUES ('admin', 'admin@sys.local', 'System administrator');
INSERT INTO projects (name, budget) VALUES ('Migration Alpha', 50000.00);
INSERT INTO tasks (title, status, assigned_to) VALUES ('Setup Database', 'in_progress', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_projects_manager_id ON projects(manager_id);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_project_members_user ON project_members(user_id);
ALTER TABLE users ADD COLUMN age INTEGER;
ALTER TABLE users ADD COLUMN timezone VARCHAR(100);
ALTER TABLE users ADD COLUMN company_name VARCHAR(255);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN approval_status VARCHAR(50) DEFAULT 'pending';
ALTER TABLE tasks ADD COLUMN review_comments TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT[];
ALTER TABLE tasks ADD COLUMN flag_color VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_scope VARCHAR(50);
ALTER TABLE project_members ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_audited TIMESTAMP;
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE project_members ADD COLUMN certification_date DATE;
ALTER TABLE users ADD COLUMN primary_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN risk_score INTEGER;
ALTER TABLE project_members ADD COLUMN work_location VARCHAR(100);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN temporary_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN registration_date DATE;
ALTER TABLE projects ADD COLUMN launched_date DATE;
ALTER TABLE tasks ADD COLUMN finalized_date DATE;
ALTER TABLE project_members ADD COLUMN contract_end_date DATE;
ALTER TABLE users ADD COLUMN password_reset_token TEXT;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN team_id INTEGER;
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN phase_step INTEGER;
ALTER TABLE project_members ADD COLUMN manager_id INTEGER;
ALTER TABLE users ADD COLUMN address_line1 TEXT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE projects ADD COLUMN country_code VARCHAR(5);
ALTER TABLE tasks ADD COLUMN priority_order INTEGER;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE users ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN blocker_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN state_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE tasks ADD COLUMN resolution_date DATE;
ALTER TABLE project_members ADD COLUMN feedback_score INTEGER;
ALTER TABLE users ADD COLUMN country_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN board_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN skills_list TEXT[];