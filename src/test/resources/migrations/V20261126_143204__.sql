DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_roles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    department_code VARCHAR(50),
    employee_level INTEGER,
    security_clearance_rank INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    project_status VARCHAR(50),
    manager_id INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_assigned VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_roles (
    role_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(100),
    permission_level INTEGER
);
GRANT SELECT, INSERT, UPDATE ON system_users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT ON system_users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO system_users (username, email, department_code, employee_level, security_clearance_rank) VALUES ('admin_user', 'admin@corp.com', 'MGMT', 5, 10);
INSERT INTO projects (project_name, description, budget_allocated, project_status, manager_id) VALUES ('Infrastructure Migration', 'Moving internal DBs to cloud', 50000.00, 'PLANNING', 1);
INSERT INTO tasks (project_id, title, details, priority_level, estimated_hours) VALUES (1, 'Schema Design', 'Create core tables', 1, 40);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial migration schema started.');
ALTER TABLE system_users ADD COLUMN temporary_access_key VARCHAR(100);
ALTER TABLE system_users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE system_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE system_users ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN requires_audit BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_weight FLOAT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category_label VARCHAR(100);
ALTER TABLE tasks ADD COLUMN recurrence_interval VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_reference VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN revision_number INTEGER DEFAULT 1;
ALTER TABLE users_roles ADD COLUMN assigned_by_admin_id INTEGER;
ALTER TABLE users_roles ADD COLUMN expiration_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_roles ADD COLUMN inherited_from_group VARCHAR(100);
ALTER TABLE users_roles ADD COLUMN is_temporary_role BOOLEAN DEFAULT FALSE;
ALTER TABLE users_roles ADD COLUMN access_scope VARCHAR(100);
INSERT INTO system_users (username, email, department_code, employee_level, security_clearance_rank) VALUES ('dev_one', 'dev1@corp.com', 'DEV', 2, 2);
INSERT INTO system_users (username, email, department_code, employee_level, security_clearance_rank) VALUES ('dev_two', 'dev2@corp.com', 'DEV', 2, 2);
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 2, 'LEAD_DEV');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 3, 'JUNIOR_DEV');
INSERT INTO users_roles (user_id, role_name, permission_level) VALUES (1, 'SUPER_ADMIN', 100);
INSERT INTO users_roles (user_id, role_name, permission_level) VALUES (2, 'DEVELOPER', 50);
INSERT INTO users_roles (user_id, role_name, permission_level) VALUES (3, 'DEVELOPER', 50);
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_window_start TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN deployment_window_end TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN automated_testing_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN failure_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN sentiment_rating INTEGER DEFAULT 5;
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN redacted_content BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN external_link_ref VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_dedicated_weekly INTEGER DEFAULT 40;
ALTER TABLE project_members ADD COLUMN vacation_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN primary_skillset VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hardware_provisioned VARCHAR(255);
ALTER TABLE project_members ADD COLUMN office_desk_id VARCHAR(50)