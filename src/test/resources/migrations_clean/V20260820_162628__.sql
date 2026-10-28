DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

CREATE TABLE IF NOT EXISTS organizations (organization_id SERIAL PRIMARY KEY, organization_name VARCHAR(255) NOT NULL UNIQUE, organization_description TEXT, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, is_active BOOLEAN DEFAULT true, organization_type VARCHAR(50) CHECK (organization_type IN ('nonprofit', 'forprofit', 'government', 'educational', 'healthcare')));

CREATE TABLE IF NOT EXISTS users (user_id SERIAL PRIMARY KEY, username VARCHAR(100) NOT NULL UNIQUE, email VARCHAR(255) NOT NULL UNIQUE, full_name VARCHAR(255) NOT NULL, password_hash VARCHAR(512) NOT NULL, organization_id INTEGER NOT NULL REFERENCES organizations(organization_id), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, last_login TIMESTAMP, is_active BOOLEAN DEFAULT true, user_role VARCHAR(50) CHECK (user_role IN ('admin', 'manager', 'analyst', 'viewer')));

CREATE TABLE IF NOT EXISTS projects (project_id SERIAL PRIMARY KEY, project_name VARCHAR(255) NOT NULL, project_description TEXT, organization_id INTEGER NOT NULL REFERENCES organizations(organization_id), created_by INTEGER NOT NULL REFERENCES users(user_id), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, is_active BOOLEAN DEFAULT true, budget NUMERIC(15, 2) CHECK (budget >= 0), timeline_start_date DATE, timeline_end_date DATE, project_status VARCHAR(50) CHECK (project_status IN ('planning', 'active', 'paused', 'completed', 'archived')));

CREATE TABLE IF NOT EXISTS tasks (task_id SERIAL PRIMARY KEY, task_name VARCHAR(255) NOT NULL, task_description TEXT, project_id INTEGER NOT NULL REFERENCES projects(project_id), assigned_to INTEGER REFERENCES users(user_id), created_by INTEGER NOT NULL REFERENCES users(user_id), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, due_date DATE, priority VARCHAR(20) CHECK (priority IN ('low', 'medium', 'high', 'critical')), task_status VARCHAR(50) CHECK (task_status IN ('todo', 'inprogress', 'review', 'completed', 'blocked')), estimated_hours NUMERIC(10, 2) CHECK (estimated_hours >= 0), actual_hours NUMERIC(10, 2) CHECK (actual_hours >= 0));

CREATE TABLE IF NOT EXISTS comments (comment_id SERIAL PRIMARY KEY, task_id INTEGER NOT NULL REFERENCES tasks(task_id), user_id INTEGER NOT NULL REFERENCES users(user_id), comment_text TEXT NOT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, is_edited BOOLEAN DEFAULT false, is_deleted BOOLEAN DEFAULT false);

CREATE TABLE IF NOT EXISTS attachments (attachment_id SERIAL PRIMARY KEY, task_id INTEGER NOT NULL REFERENCES tasks(task_id), uploaded_by INTEGER NOT NULL REFERENCES users(user_id), file_name VARCHAR(512) NOT NULL, file_type VARCHAR(50), file_size INTEGER CHECK (file_size > 0), uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, file_url TEXT NOT NULL);

CREATE TABLE IF NOT EXISTS audit_logs (log_id BIGSERIAL PRIMARY KEY, user_id INTEGER REFERENCES users(user_id), action_type VARCHAR(100) NOT NULL, table_name VARCHAR(100) NOT NULL, record_id INTEGER, old_values TEXT, new_values TEXT, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, ip_address VARCHAR(45));

CREATE TABLE IF NOT EXISTS notifications (notification_id SERIAL PRIMARY KEY, user_id INTEGER NOT NULL REFERENCES users(user_id), notification_type VARCHAR(100) NOT NULL, notification_message TEXT NOT NULL, related_entity_type VARCHAR(50), related_entity_id INTEGER, is_read BOOLEAN DEFAULT false, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, read_at TIMESTAMP);

CREATE TABLE IF NOT EXISTS permissions (permission_id SERIAL PRIMARY KEY, permission_name VARCHAR(100) NOT NULL UNIQUE, permission_description TEXT);

CREATE TABLE IF NOT EXISTS role_permissions (role_permission_id SERIAL PRIMARY KEY, user_role VARCHAR(50) NOT NULL, permission_id INTEGER NOT NULL REFERENCES permissions(permission_id), UNIQUE(user_role, permission_id));

INSERT INTO permissions (permission_name, permission_description) VALUES ('create_project', 'Ability to create new projects'), ('edit_project', 'Ability to edit existing projects'), ('delete_project', 'Ability to delete projects'), ('create_task', 'Ability to create new tasks'), ('edit_task', 'Ability to edit existing tasks'), ('delete_task', 'Ability to delete tasks'), ('assign_task', 'Ability to assign tasks to users'), ('view_audit_logs', 'Ability to view audit logs'), ('manage_users', 'Ability to manage users'), ('manage_permissions', 'Ability to manage permissions'), ('view_reports', 'Ability to view reports'), ('export_data', 'Ability to export data');

DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS migration_manager;
CREATE USER migration_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS migration_analyst;
CREATE USER migration_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS migration_viewer;
CREATE USER migration_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE complex_migration_db TO migration_admin;
GRANT CONNECT ON DATABASE complex_migration_db TO migration_manager;
GRANT CONNECT ON DATABASE complex_migration_db TO migration_analyst;
GRANT CONNECT ON DATABASE complex_migration_db TO migration_viewer;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_manager;
GRANT USAGE ON SCHEMA public TO migration_analyst;
GRANT USAGE ON SCHEMA public TO migration_viewer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE ON organizations TO migration_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO migration_manager;
GRANT SELECT, INSERT, UPDATE ON users TO migration_manager;
GRANT SELECT ON permissions TO migration_manager;
GRANT SELECT ON role_permissions TO migration_manager;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_manager;

GRANT SELECT, INSERT, UPDATE ON tasks TO migration_analyst;
GRANT SELECT, INSERT, UPDATE ON comments TO migration_analyst;
GRANT SELECT, INSERT, UPDATE ON attachments TO migration_analyst;
GRANT SELECT ON projects TO migration_analyst;
GRANT SELECT ON users TO migration_analyst;
GRANT SELECT ON notifications TO migration_analyst;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_analyst;

GRANT SELECT ON organizations TO migration_viewer;
GRANT SELECT ON users TO migration_viewer;
GRANT SELECT ON projects TO migration_viewer;
GRANT SELECT ON tasks TO migration_viewer;
GRANT SELECT ON comments TO migration_viewer;
GRANT SELECT ON attachments TO migration_viewer;
GRANT SELECT ON notifications TO migration_viewer;

CREATE INDEX IF NOT EXISTS idx_users_organization_id ON users(organization_id);
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_projects_organization_id ON projects(organization_id);
CREATE INDEX IF NOT EXISTS idx_projects_created_by ON projects(created_by);
CREATE INDEX IF NOT EXISTS idx_tasks_project_id ON tasks(project_id);
CREATE INDEX IF NOT EXISTS idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX IF NOT EXISTS idx_tasks_created_by ON tasks(created_by);
CREATE INDEX IF NOT EXISTS idx_comments_task_id ON comments(task_id);
CREATE INDEX IF NOT EXISTS idx_comments_user_id ON comments(user_id);
CREATE INDEX IF NOT EXISTS idx_attachments_task_id ON attachments(task_id);
CREATE INDEX IF NOT EXISTS idx_attachments_uploaded_by ON attachments(uploaded_by);
CREATE INDEX IF NOT EXISTS idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX IF NOT EXISTS idx_audit_logs_created_at ON audit_logs(created_at);
CREATE INDEX IF NOT EXISTS idx_notifications_user_id ON notifications(user_id);
CREATE INDEX IF NOT EXISTS idx_notifications_is_read ON notifications(is_read);

CREATE INDEX IF NOT EXISTS idx_organizations_is_active ON organizations(is_active);
CREATE INDEX IF NOT EXISTS idx_users_is_active ON users(is_active);
CREATE INDEX IF NOT EXISTS idx_projects_is_active ON projects(is_active);
CREATE INDEX IF NOT EXISTS idx_tasks_status ON tasks(task_status);
CREATE INDEX IF NOT EXISTS idx_tasks_priority ON tasks(priority);

ALTER TABLE organizations OWNER TO migration_admin;
ALTER TABLE users OWNER TO migration_admin;
ALTER TABLE projects OWNER TO migration_admin;
ALTER TABLE tasks OWNER TO migration_admin;
ALTER TABLE comments OWNER TO migration_admin;
ALTER TABLE attachments OWNER TO migration_admin;
ALTER TABLE audit_logs OWNER TO migration_admin;
ALTER TABLE notifications OWNER TO migration_admin;
ALTER TABLE permissions OWNER TO migration_admin;
ALTER TABLE role_permissions OWNER TO migration_admin;

GRANT migration_admin TO migration_manager;
GRANT migration_admin TO migration_analyst;
GRANT migration_admin TO migration_viewer;