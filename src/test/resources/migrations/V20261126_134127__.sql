DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP WITH TIME ZONE,
    preferences_theme VARCHAR(20) DEFAULT 'dark',
    profile_bio TEXT,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name VARCHAR(100) NOT NULL,
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    budget_limit NUMERIC(18, 2),
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    priority_level INTEGER DEFAULT 1,
    tags TEXT[],
    version_label VARCHAR(10)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    can_edit BOOLEAN DEFAULT FALSE,
    can_delete BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER DEFAULT 0,
    is_urgent BOOLEAN DEFAULT FALSE,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users (username, email, profile_bio) VALUES ('admin_user', 'admin@system.local', 'Primary system administrator');
INSERT INTO projects (name, description, budget_limit) VALUES ('Alpha Project', 'Core architecture migration', 50000.00);
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Initial Database Schema Setup', 20);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Security Audit Phase 1', 15);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Configuration Management', 10);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Backup Implementation', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Log Aggregation Setup', 8);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_members_member_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO service_app;
ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE users ADD COLUMN auth_token_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_members_user ON project_members(user_id);
CREATE INDEX idx_tasks_status ON project_tasks(status);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_deadline ON projects(deadline);
CREATE INDEX idx_tasks_due_date ON project_tasks(due_date);
CREATE INDEX idx_users_active ON users(is_active);
CREATE INDEX idx_projects_public ON projects(is_public);
CREATE INDEX idx_tasks_urgent ON project_tasks(is_urgent);
CREATE INDEX idx_members_role ON project_members(role_title);
CREATE INDEX idx_projects_name ON projects(name);
CREATE INDEX idx_tasks_title ON project_tasks(title);
CREATE INDEX idx_users_login_attempts ON users(login_attempts);
CREATE INDEX idx_projects_priority ON projects(priority_level);
CREATE INDEX idx_tasks_completion ON project_tasks(completion_percentage);
CREATE INDEX idx_users_created_at ON users(created_at);
CREATE INDEX idx_projects_created_at ON projects(created_at);
CREATE INDEX idx_tasks_created_at ON project_tasks(created_at);
CREATE INDEX idx_members_joined_at ON project_members(joined_at);
CREATE INDEX idx_users_updated_by ON users(last_updated_by);
CREATE INDEX idx_projects_archival ON projects(archival_status);
CREATE INDEX idx_tasks_category ON project_tasks(category_id);
CREATE INDEX idx_tasks_reviewer ON project_tasks(reviewer_id);
CREATE INDEX idx_tasks_updated_at ON project_tasks(updated_at);
CREATE INDEX idx_projects_cost_center ON projects(cost_center_code);
CREATE INDEX idx_projects_env ON projects(deployment_env);
CREATE INDEX idx_users_verified ON users(email_verified);
CREATE INDEX idx_tasks_actual_hours ON project_tasks(actual_hours);
CREATE INDEX idx_tasks_estimated_hours ON project_tasks(estimated_hours);
CREATE INDEX idx_users_theme ON users(preferences_theme);
CREATE INDEX idx_projects_version ON projects(version_label);
CREATE INDEX idx_members_can_edit ON project_members(can_edit);
CREATE INDEX idx_members_can_delete ON project_members(can_delete);
CREATE INDEX idx_projects_audit_trail ON projects(audit_trail_id);
CREATE INDEX idx_tasks_recurrence ON project_tasks(recurrence_rule);
CREATE INDEX idx_users_phone ON users(phone_number);
CREATE INDEX idx_projects_tags ON projects(tags);
CREATE INDEX idx_tasks_notes ON project_tasks(notes);
CREATE INDEX idx_users_bio ON users(profile_bio);
CREATE INDEX idx_projects_description ON projects(description);
CREATE INDEX idx_tasks_blockers ON project_tasks(blockers);
CREATE INDEX idx_tasks_resolution ON project_tasks(resolution_reason);
CREATE INDEX idx_users_last_login ON users(last_login);
CREATE INDEX idx_projects_budget ON projects(budget_limit);
CREATE INDEX idx_tasks_status_due ON project_tasks(status, due_date);
CREATE INDEX idx_users_username_email ON users(username, email);
CREATE INDEX idx_projects_owner_name ON projects(owner_id, name);
CREATE INDEX idx_tasks_project_assigned ON project_tasks(project_id, assigned_to);
CREATE INDEX idx_members_project_user ON project_members(project_id, user_id);
CREATE INDEX idx_users_active_login ON users(is_active, last_login);
CREATE INDEX idx_tasks_due_urgency ON project_tasks(due_date, is_urgent);
CREATE INDEX idx_projects_priority_deadline ON projects(priority_level, deadline);
CREATE INDEX idx_tasks_project_status ON project_tasks(project_id, status);
CREATE INDEX idx_members_role_joined ON project_members(role_title, joined_at);
CREATE INDEX idx_users_email_verified ON users(email, email_verified);
CREATE INDEX idx_tasks_project_completion ON project_tasks(project_id, completion_percentage);
CREATE INDEX idx_projects_owner_created ON projects(owner_id, created_at);
CREATE INDEX idx_tasks_assigned_due ON project_tasks(assigned_to, due_date);
CREATE INDEX idx_members_user_can_edit ON project_members(user_id, can_edit);
CREATE INDEX idx_users_username_active ON users(username, is_active);
CREATE INDEX idx_projects_name_deadline ON projects(name, deadline);
CREATE INDEX idx_tasks_project_urgent ON project_tasks(project_id, is_urgent);
CREATE INDEX idx_members_project_joined ON project_members(project_id, joined_at);
CREATE INDEX idx_users_email_attempts ON users(email, login_attempts);
CREATE INDEX idx_projects_owner_budget ON projects(owner_id, budget_limit);
CREATE INDEX idx_tasks_due_completion ON project_tasks(due_date, completion_percentage);
CREATE INDEX idx_members_user_role ON project_members(user_id, role_title);
CREATE INDEX idx_users_created_theme ON users(created_at, preferences_theme);
CREATE INDEX idx_projects_created_priority ON projects(created_at, priority_level);
CREATE INDEX idx_tasks_created_updated ON project_tasks(created_at, updated_at);
CREATE INDEX idx_members_joined_can_del ON project_members(joined_at, can_delete);
CREATE INDEX idx_users_login_bio ON users(last_login, profile_bio);
CREATE INDEX idx_projects_budget_version ON projects(budget_limit, version_label);
CREATE INDEX idx_tasks_status_actual ON project_tasks(status, actual_hours);
CREATE INDEX idx_members_can_edit_del ON project_members(can_edit, can_delete);
CREATE INDEX idx_users_active_email ON users(is_active, email);
CREATE INDEX idx_projects_deadline_env ON projects(deadline, deployment_env);
CREATE INDEX idx_tasks_urgent_estimated ON project_tasks(is_urgent, estimated_hours);
CREATE INDEX idx_members_joined_user ON project_members(joined_at, user_id);
CREATE INDEX idx_users_updated_at ON users(created_at);
CREATE INDEX idx_projects_created_at_idx ON projects(created_at);
CREATE INDEX idx_tasks_created_at_idx ON project_tasks(created_at);
CREATE INDEX idx_members_joined_at_idx ON project_members(joined_at)