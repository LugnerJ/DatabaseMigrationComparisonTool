DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO app_user;
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    biography TEXT,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(20, 2),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users_profiles(user_id),
    created_by VARCHAR(100),
    updated_at TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    work_hours_allocated INTEGER DEFAULT 0
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    severity_level VARCHAR(20) DEFAULT 'low',
    phase VARCHAR(50),
    dependency_task_id INTEGER REFERENCES project_tasks(task_id),
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON users_profiles TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
INSERT INTO users_profiles (username, email, biography) VALUES ('admin_user', 'admin@system.local', 'System Administrator');
INSERT INTO projects (title, description, budget, status) VALUES ('Project Alpha', 'Core infrastructure migration', 50000.00, 'in-progress');
INSERT INTO projects (title, description, budget, status) VALUES ('Project Beta', 'User interface overhaul', 25000.00, 'planned');
INSERT INTO project_tasks (project_id, title, details, severity_level) VALUES (1, 'Setup DB', 'Initialize schema and connections', 'high');
INSERT INTO project_tasks (project_id, title, details, severity_level) VALUES (1, 'Configure Roles', 'Define user permissions', 'medium');
ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days_available INTEGER;
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Owner');
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_user_email ON users_profiles(email);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assignee_id);
COMMENT ON TABLE projects IS 'Main repository for all active and archived projects';
COMMENT ON COLUMN projects.budget IS 'Total allocated budget in USD';
COMMENT ON COLUMN users_profiles.account_balance IS 'Remaining account credit for user';
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Backup Strategy', 'Implement daily pg_dump procedures');
INSERT INTO project_tasks (project_id, title, details) VALUES (2, 'Design System', 'Draft base CSS components');
INSERT INTO project_tasks (project_id, title, details) VALUES (2, 'User Flow', 'Create onboarding diagrams');
INSERT INTO users_profiles (username, email) VALUES ('dev_one', 'dev1@system.local');
INSERT INTO users_profiles (username, email) VALUES ('dev_two', 'dev2@system.local');
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE users_profiles ALTER COLUMN email SET NOT NULL;