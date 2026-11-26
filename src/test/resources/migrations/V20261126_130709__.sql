DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department_name VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0
);
CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_system(user_id),
    role_title VARCHAR(100),
    joined_date DATE,
    reporting_to INTEGER,
    office_location VARCHAR(100),
    employment_type VARCHAR(50),
    salary_grade INTEGER,
    performance_score DECIMAL(5, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level VARCHAR(20),
    client_name VARCHAR(200),
    contract_value NUMERIC(15, 2),
    status_code VARCHAR(20),
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_owner INTEGER REFERENCES users_system(user_id),
    title VARCHAR(255) NOT NULL,
    task_details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    progress_percentage INTEGER,
    difficulty_rank INTEGER,
    is_urgent BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_system(user_id),
    comment_text TEXT,
    comment_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    sentiment_score DECIMAL(3, 2),
    reply_to_comment_id INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    assignment_date DATE,
    allocation_percentage INTEGER,
    responsibility_area VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE,
    special_notes TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users_system TO project_manager;
GRANT SELECT, INSERT, UPDATE ON team_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON users_system TO developer_role;
GRANT SELECT ON team_members TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_role;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE team_members ADD COLUMN IF NOT EXISTS bio_summary TEXT;
ALTER TABLE team_members ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS last_status_update TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS vacation_start_date DATE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS vacation_end_date DATE;
INSERT INTO users_system (username, email, department_name) VALUES ('admin_user', 'admin@example.com', 'IT');
INSERT INTO projects (project_name, budget, status_code) VALUES ('Alpha Migration', 50000.00, 'OPEN');
INSERT INTO tasks (title, project_id, task_owner) VALUES ('Initialize Database', 1, 1);
INSERT INTO team_members (user_id, role_title, salary_grade) VALUES (1, 'Lead Architect', 10);
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting phase one');
ALTER TABLE users_system ALTER COLUMN department_name TYPE VARCHAR(100);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN client_name TYPE VARCHAR(500);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE TEXT;
ALTER TABLE team_members ALTER COLUMN role_title TYPE VARCHAR(200);
ALTER TABLE users_system ALTER COLUMN username TYPE VARCHAR(150);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tax_id VARCHAR(50);
ALTER TABLE team_members ADD COLUMN IF NOT EXISTS nationality VARCHAR(50);
ALTER TABLE team_members ADD COLUMN IF NOT EXISTS certification_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS hide_from_client BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS assigned_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS resource_type VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS password_hash_algorithm VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS jira_ticket_ref VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS git_branch_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS signature_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS display_order INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS billing_rate_hourly NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3);