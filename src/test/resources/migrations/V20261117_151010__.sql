DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_picture_url VARCHAR(500),
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES users_app(user_id),
    department VARCHAR(100),
    manager_name VARCHAR(255)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users_app(user_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    allocation_percentage INTEGER
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_read;

INSERT INTO users_app (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'Super User');
INSERT INTO projects (name, description, status) VALUES ('Migration Project', 'Database Migration', 'ACTIVE');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Initial Schema Creation', 'COMPLETED');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial structure deployed successfully.');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN environment VARCHAR(50) DEFAULT 'production';
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_trail_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN backup_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN secondary_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(100);

ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN address TEXT;
ALTER TABLE users_app ADD COLUMN city VARCHAR(100);
ALTER TABLE users_app ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE users_app ADD COLUMN country VARCHAR(100);
ALTER TABLE users_app ADD COLUMN job_title VARCHAR(100);
ALTER TABLE users_app ADD COLUMN department_id INTEGER;
ALTER TABLE users_app ADD COLUMN salary_grade INTEGER;
ALTER TABLE users_app ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE users_app ADD COLUMN emergency_contact VARCHAR(255);

ALTER TABLE tasks ADD COLUMN severity VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN platform VARCHAR(100);
ALTER TABLE tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;

ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN device_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN session_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN client_version VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN work_location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN benefits_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN exit_reason TEXT;

CREATE INDEX idx_users_username ON users_app(username);
CREATE INDEX idx_projects_name ON projects(name);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_project_assignments_user_id ON project_assignments(user_id);