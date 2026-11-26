DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'verified'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id),
    priority_level INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(20) DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(100)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    join_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level VARCHAR(20)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON task_assignments TO developer_role;
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@example.com', 'System', 'Admin');
INSERT INTO projects (project_name, description, start_date, budget, manager_id) VALUES ('Alpha Project', 'Core development', '2023-01-01', 50000.00, 1);
INSERT INTO tasks (project_id, title, description, status, created_by) VALUES (1, 'Setup DB', 'Initialize schema', 'active', 1);
INSERT INTO task_assignments (task_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 1, 'Owner');
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_manager ON projects(manager_id);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_assignments ADD COLUMN comment TEXT;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN role_title VARCHAR(50);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE task_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE users ADD COLUMN language VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN iteration_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN reference_link TEXT;
ALTER TABLE task_assignments ADD COLUMN work_summary TEXT;
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN external_id VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN shift_id INTEGER;
ALTER TABLE users ADD COLUMN office_address TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN skill_set VARCHAR(255);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE task_assignments ADD COLUMN manager_approval_date TIMESTAMP;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN testing_status VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN feedback TEXT;
ALTER TABLE users ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN legal_entity VARCHAR(100);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE users ADD COLUMN skills_list TEXT;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN sub_task_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN project_preference TEXT;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN access_code VARCHAR(10);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE task_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN quarterly_goal TEXT;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_assignments ADD COLUMN badge_name VARCHAR(50);
ALTER TABLE users ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN industry_sector VARCHAR(50);
ALTER TABLE tasks ADD COLUMN logs_summary TEXT;
ALTER TABLE task_assignments ADD COLUMN team_id INTEGER;
ALTER TABLE users ADD COLUMN access_expiry TIMESTAMP;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE task_assignments ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE users ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_assurance_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN resource_type VARCHAR(20);
ALTER TABLE users ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN work_type VARCHAR(20);
ALTER TABLE users ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE projects ADD COLUMN infrastructure_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN configuration_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE users ADD COLUMN organization_unit VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(20);
ALTER TABLE tasks ADD COLUMN feature_flag_key VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN time_zone_offset VARCHAR(10)