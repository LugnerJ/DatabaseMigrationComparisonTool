DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS task_comments CASCADE;
DROP TABLE IF EXISTS attachments CASCADE;
DROP TABLE IF EXISTS notifications CASCADE;
DROP TABLE IF EXISTS api_keys CASCADE;
DROP TABLE IF EXISTS webhooks CASCADE;
DROP TABLE IF EXISTS task_comments CASCADE;
DROP TABLE IF EXISTS tasks CASCADE;
DROP TABLE IF EXISTS project_members CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS organization_members CASCADE;
DROP TABLE IF EXISTS organizations CASCADE;
DROP TABLE IF EXISTS sessions CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS role_permissions CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS roles CASCADE;
DROP TABLE IF EXISTS users CASCADE;

CREATE TABLE users (user_id SERIAL PRIMARY KEY, username VARCHAR(255) NOT NULL UNIQUE, email VARCHAR(255) NOT NULL UNIQUE, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, is_active BOOLEAN DEFAULT TRUE, last_login TIMESTAMP, account_status VARCHAR(50) DEFAULT 'active', verification_token VARCHAR(500), two_factor_enabled BOOLEAN DEFAULT FALSE);

CREATE TABLE roles (role_id SERIAL PRIMARY KEY, role_name VARCHAR(100) NOT NULL UNIQUE, description TEXT, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, is_system_role BOOLEAN DEFAULT FALSE, permissions_count INTEGER DEFAULT 0);

CREATE TABLE user_roles (user_role_id SERIAL PRIMARY KEY, user_id INTEGER NOT NULL REFERENCES users(user_id), role_id INTEGER NOT NULL REFERENCES roles(role_id), assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, assigned_by INTEGER REFERENCES users(user_id), is_primary_role BOOLEAN DEFAULT FALSE);

CREATE TABLE permissions (permission_id SERIAL PRIMARY KEY, permission_name VARCHAR(150) NOT NULL UNIQUE, permission_code VARCHAR(100) NOT NULL UNIQUE, description TEXT, resource_type VARCHAR(100), action_type VARCHAR(50), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, is_system_permission BOOLEAN DEFAULT FALSE);

CREATE TABLE role_permissions (role_permission_id SERIAL PRIMARY KEY, role_id INTEGER NOT NULL REFERENCES roles(role_id), permission_id INTEGER NOT NULL REFERENCES permissions(permission_id), granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, granted_by INTEGER REFERENCES users(user_id));

CREATE TABLE audit_logs (audit_log_id BIGSERIAL PRIMARY KEY, user_id INTEGER REFERENCES users(user_id), action_type VARCHAR(100) NOT NULL, resource_type VARCHAR(100) NOT NULL, resource_id INTEGER, old_values TEXT, new_values TEXT, user_agent TEXT, timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP, status VARCHAR(50), error_message TEXT);

CREATE TABLE sessions (session_id UUID PRIMARY KEY, user_id INTEGER NOT NULL REFERENCES users(user_id), session_token VARCHAR(500) NOT NULL UNIQUE, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, expires_at TIMESTAMP NOT NULL, last_activity TIMESTAMP DEFAULT CURRENT_TIMESTAMP, user_agent TEXT, is_valid BOOLEAN DEFAULT TRUE, terminated_at TIMESTAMP);

CREATE TABLE organizations (organization_id SERIAL PRIMARY KEY, organization_name VARCHAR(255) NOT NULL, organization_code VARCHAR(100) NOT NULL UNIQUE, description TEXT, created_by INTEGER NOT NULL REFERENCES users(user_id), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, is_active BOOLEAN DEFAULT TRUE, industry_type VARCHAR(100), country VARCHAR(100), employee_count INTEGER);

CREATE TABLE organization_members (member_id SERIAL PRIMARY KEY, organization_id INTEGER NOT NULL REFERENCES organizations(organization_id), user_id INTEGER NOT NULL REFERENCES users(user_id), role_id INTEGER REFERENCES roles(role_id), joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, invited_by INTEGER REFERENCES users(user_id), status VARCHAR(50) DEFAULT 'active');

CREATE TABLE projects (project_id SERIAL PRIMARY KEY, project_name VARCHAR(255) NOT NULL, project_code VARCHAR(100) NOT NULL, organization_id INTEGER NOT NULL REFERENCES organizations(organization_id), created_by INTEGER NOT NULL REFERENCES users(user_id), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, description TEXT, status VARCHAR(50) DEFAULT 'active', budget NUMERIC(15,2), start_date DATE, end_date DATE, is_archived BOOLEAN DEFAULT FALSE);

CREATE TABLE project_members (project_member_id SERIAL PRIMARY KEY, project_id INTEGER NOT NULL REFERENCES projects(project_id), user_id INTEGER NOT NULL REFERENCES users(user_id), role_id INTEGER REFERENCES roles(role_id), added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, added_by INTEGER REFERENCES users(user_id), contribution_percentage NUMERIC(5,2));

CREATE TABLE tasks (task_id SERIAL PRIMARY KEY, project_id INTEGER NOT NULL REFERENCES projects(project_id), task_name VARCHAR(255) NOT NULL, task_description TEXT, created_by INTEGER NOT NULL REFERENCES users(user_id), assigned_to INTEGER REFERENCES users(user_id), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, due_date DATE, priority VARCHAR(50) DEFAULT 'medium', status VARCHAR(50) DEFAULT 'pending', estimated_hours NUMERIC(8,2), actual_hours NUMERIC(8,2));

CREATE TABLE task_comments (comment_id BIGSERIAL PRIMARY KEY, task_id INTEGER NOT NULL REFERENCES tasks(task_id), user_id INTEGER NOT NULL REFERENCES users(user_id), comment_text TEXT NOT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, is_deleted BOOLEAN DEFAULT FALSE, mention_ids INTEGER ARRAY);

CREATE TABLE attachments (attachment_id BIGSERIAL PRIMARY KEY, task_id INTEGER REFERENCES tasks(task_id), uploaded_by INTEGER NOT NULL REFERENCES users(user_id), file_name VARCHAR(500) NOT NULL, file_size INTEGER NOT NULL, file_type VARCHAR(50), file_path VARCHAR(1000) NOT NULL, uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, is_deleted BOOLEAN DEFAULT FALSE, storage_location VARCHAR(255));

CREATE TABLE notifications (notification_id BIGSERIAL PRIMARY KEY, user_id INTEGER NOT NULL REFERENCES users(user_id), notification_type VARCHAR(100) NOT NULL, related_user_id INTEGER REFERENCES users(user_id), related_resource_id INTEGER, related_resource_type VARCHAR(100), message TEXT NOT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, read_at TIMESTAMP, is_read BOOLEAN DEFAULT FALSE, notification_channel VARCHAR(50));

CREATE TABLE api_keys (api_key_id SERIAL PRIMARY KEY, user_id INTEGER NOT NULL REFERENCES users(user_id), key_name VARCHAR(255) NOT NULL, api_key_hash VARCHAR(500) NOT NULL UNIQUE, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, last_used_at TIMESTAMP, expires_at TIMESTAMP, is_active BOOLEAN DEFAULT TRUE, scopes TEXT ARRAY);

CREATE TABLE webhooks (webhook_id SERIAL PRIMARY KEY, organization_id INTEGER NOT NULL REFERENCES organizations(organization_id), webhook_url VARCHAR(1000) NOT NULL, event_types TEXT ARRAY, created_by INTEGER NOT NULL REFERENCES users(user_id), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, is_active BOOLEAN DEFAULT TRUE, secret_key VARCHAR(500), retry_count INTEGER DEFAULT 0);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO admin_user;

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_created_at ON users(created_at);
CREATE INDEX idx_user_roles_user_id ON user_roles(user_id);
CREATE INDEX idx_user_roles_role_id ON user_roles(role_id);
CREATE INDEX idx_role_permissions_role_id ON role_permissions(role_id);
CREATE INDEX idx_role_permissions_permission_id ON role_permissions(permission_id);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp);
CREATE INDEX idx_audit_logs_resource ON audit_logs(resource_type, resource_id);
CREATE INDEX idx_sessions_user_id ON sessions(user_id);
CREATE INDEX idx_sessions_expires_at ON sessions(expires_at);
CREATE INDEX idx_organizations_created_by ON organizations(created_by);
CREATE INDEX idx_organizations_code ON organizations(organization_code);
CREATE INDEX idx_organization_members_org_id ON organization_members(organization_id);
CREATE INDEX idx_organization_members_user_id ON organization_members(user_id);
CREATE INDEX idx_projects_organization_id ON projects(organization_id);
CREATE INDEX idx_projects_created_by ON projects(created_by);
CREATE INDEX idx_projects_code ON projects(project_code);
CREATE INDEX idx_project_members_project_id ON project_members(project_id);
CREATE INDEX idx_project_members_user_id ON project_members(user_id);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_created_by ON tasks(created_by);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_task_comments_user_id ON task_comments(user_id);
CREATE INDEX idx_attachments_task_id ON attachments(task_id);
CREATE INDEX idx_attachments_uploaded_by ON attachments(uploaded_by);
CREATE INDEX idx_notifications_user_id ON notifications(user_id);
CREATE INDEX idx_notifications_created_at ON notifications(created_at);
CREATE INDEX idx_notifications_read ON notifications(is_read);
CREATE INDEX idx_api_keys_user_id ON api_keys(user_id);
CREATE INDEX idx_api_keys_active ON api_keys(is_active);
CREATE INDEX idx_webhooks_organization_id ON webhooks(organization_id);
CREATE INDEX idx_webhooks_active ON webhooks(is_active);

INSERT INTO roles (role_name, description, is_system_role, permissions_count) VALUES ('Super Admin', 'Full system access with all permissions', TRUE, 50);
INSERT INTO roles (role_name, description, is_system_role, permissions_count) VALUES ('Organization Admin', 'Administrator for organization level', TRUE, 35);
INSERT INTO roles (role_name, description, is_system_role, permissions_count) VALUES ('Project Manager', 'Manage projects and team members', TRUE, 25);
INSERT INTO roles (role_name, description, is_system_role, permissions_count) VALUES ('Team Member', 'Regular team member with task execution rights', TRUE, 15);
INSERT INTO roles (role_name, description, is_system_role, permissions_count) VALUES ('Viewer', 'Read-only access to resources', TRUE, 5);

INSERT INTO permissions (permission_name, permission_code, description, resource_type, action_type, is_system_permission) VALUES ('Create User', 'USER_CREATE', 'Permission to create new users in the system', 'users', 'create', TRUE);
INSERT INTO permissions (permission_name, permission_code, description, resource_type, action_type, is_system_permission) VALUES ('Edit User', 'USER_EDIT', 'Permission to edit user profiles and settings', 'users', 'update', TRUE);
INSERT INTO permissions (permission_name, permission_code, description, resource_type, action_type, is_system_permission) VALUES ('Delete User', 'USER_DELETE', 'Permission to delete users from the system', 'users', 'delete', TRUE);
INSERT INTO permissions (permission_name, permission_code, description, resource_type, action_type, is_system_permission) VALUES ('Create Organization', 'ORG_CREATE', 'Permission to create new organizations', 'organizations', 'create', TRUE);
INSERT INTO permissions (permission_name, permission_code, description, resource_type, action_type, is_system_permission) VALUES ('Manage Organization', 'ORG_MANAGE', 'Permission to manage organization settings and members', 'organizations', 'update', TRUE);
INSERT INTO permissions (permission_name, permission_code, description, resource_type, action_type, is_system_permission) VALUES ('Create Project', 'PROJECT_CREATE', 'Permission to create new projects', 'projects', 'create', TRUE);
INSERT INTO permissions (permission_name, permission_code, description, resource_type, action_type, is_system_permission) VALUES ('Edit Project', 'PROJECT_EDIT', 'Permission to edit project details', 'projects', 'update', TRUE);
INSERT INTO permissions (permission_name, permission_code, description, resource_type, action_type, is_system_permission) VALUES ('Create Task', 'TASK_CREATE', 'Permission to create tasks within projects', 'tasks', 'create', TRUE);
INSERT INTO permissions (permission_name, permission_code, description, resource_type, action_type, is_system_permission) VALUES ('Edit Task', 'TASK_EDIT', 'Permission to edit task details and assignments', 'tasks', 'update', TRUE);
INSERT INTO permissions (permission_name, permission_code, description, resource_type, action_type, is_system_permission) VALUES ('View Analytics', 'ANALYTICS_VIEW', 'Permission to view analytics and reports', 'analytics', 'read', TRUE);
INSERT INTO permissions (permission_name, permission_code, description, resource_type, action_type, is_system_permission) VALUES ('Manage Webhooks', 'WEBHOOK_MANAGE', 'Permission to manage webhook configurations', 'webhooks', 'admin', TRUE);