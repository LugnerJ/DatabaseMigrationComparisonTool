DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences_data TEXT,
    profile_picture_url VARCHAR(500),
    department VARCHAR(100),
    employee_id INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_app(user_id),
    status VARCHAR(50),
    priority_level INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_template BOOLEAN DEFAULT FALSE,
    external_ref_id VARCHAR(100),
    tags TEXT[]
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users_app(user_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    is_billable BOOLEAN DEFAULT TRUE,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_primary BOOLEAN DEFAULT FALSE,
    comments TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    access_level VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS office_location VARCHAR(200);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS social_handle VARCHAR(100);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS access_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS arch_category VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS color_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_scope VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_path VARCHAR(1000);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blockers TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependency_ids INTEGER[];
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS quality_rating INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS review_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS recurrence_rule TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS contribution_percent NUMERIC(5,2);
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS report_to_manager BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS invitation_token VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS last_activity_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS review_notes TEXT;
INSERT INTO users_app (username, email, bio) VALUES ('admin_sys', 'admin@sys.local', 'Primary System Administrator');
INSERT INTO projects (project_name, budget) VALUES ('Foundation Infrastructure', 500000.00);
INSERT INTO tasks (title, project_id) VALUES ('Initial Database Migration', 1);
INSERT INTO task_assignments (task_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 1, 'Owner');
COMMIT;