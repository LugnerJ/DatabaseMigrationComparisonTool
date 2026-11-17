DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_read_only_user;
DROP USER IF EXISTS app_admin_user;

CREATE USER app_read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_app(user_id),
    budget NUMERIC(15, 2),
    status_code VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 0,
    assigned_user_id INTEGER REFERENCES users_app(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    completion_percentage INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES users_app(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users_app (username, email, access_level) VALUES ('admin_user', 'admin@internal.com', 10);
INSERT INTO projects (project_name, manager_id, budget) VALUES ('Main Alpha Project', 1, 50000.00);
INSERT INTO tasks (project_id, task_name, priority) VALUES (1, 'Initial Setup', 1);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;

ALTER TABLE users_app ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_app ADD COLUMN temp_field_1 INTEGER;
ALTER TABLE users_app ADD COLUMN temp_field_2 INTEGER;
ALTER TABLE users_app ADD COLUMN temp_field_3 INTEGER;
ALTER TABLE users_app ADD COLUMN temp_field_4 INTEGER;
ALTER TABLE users_app ADD COLUMN temp_field_5 INTEGER;
ALTER TABLE users_app ADD COLUMN temp_field_6 INTEGER;
ALTER TABLE users_app ADD COLUMN temp_field_7 INTEGER;
ALTER TABLE users_app ADD COLUMN temp_field_8 INTEGER;
ALTER TABLE users_app ADD COLUMN temp_field_9 INTEGER;
ALTER TABLE users_app ADD COLUMN temp_field_10 INTEGER;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN meta_data TEXT;
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN sequence_order INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN labels TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN approved_by INTEGER;
ALTER TABLE tasks ADD COLUMN last_modified_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visible_to_clients BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE task_comments ADD COLUMN signature_text TEXT;
ALTER TABLE task_comments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN original_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN invite_token VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN access_granted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN expires_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN working_hours_per_week INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN report_to_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;