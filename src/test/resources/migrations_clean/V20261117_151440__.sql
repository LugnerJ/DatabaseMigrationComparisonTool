DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_app;
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    profile_bio TEXT,
    phone_number VARCHAR(50),
    department_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    created_by_user_id INTEGER REFERENCES users(user_id),
    priority_score INTEGER,
    tags VARCHAR(100),
    description TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    external_ref_id VARCHAR(100)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permissions_mask INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    max_hours_weekly INTEGER,
    department_override VARCHAR(50),
    notes TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to_user_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    complexity_points INTEGER,
    estimated_effort_hours INTEGER,
    actual_effort_hours INTEGER,
    is_blocking BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_updated_at TIMESTAMP,
    task_type VARCHAR(50),
    milestone_id INTEGER,
    is_recurrent BOOLEAN DEFAULT FALSE,
    recurrence_interval VARCHAR(50),
    severity_rating INTEGER,
    completion_percentage INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user_app;
ALTER TABLE users ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN IF NOT EXISTS timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE users ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE users ADD COLUMN IF NOT EXISTS auth_token VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS notification_settings TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_cycle VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS employment_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS cost_center VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS remote_worker BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS emergency_contact_phone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reviewer_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS qa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS deployment_target VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_log_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS metadata_json TEXT;
INSERT INTO users (username, email, role_level, profile_bio) VALUES ('admin_root', 'admin@internal.local', 99, 'System administrator account for configuration management');
INSERT INTO projects (project_name, budget, status) VALUES ('Initial Infrastructure Setup', 50000.00, 'ACTIVE');
INSERT INTO project_tasks (title, status, complexity_points) VALUES ('Database Migration Initialization', 'DONE', 5);
INSERT INTO project_tasks (title, status, complexity_points) VALUES ('User Security Baseline', 'IN_PROGRESS', 8);
INSERT INTO project_tasks (title, status, complexity_points) VALUES ('Schema Optimization', 'PLANNED', 13);
INSERT INTO project_tasks (title, status, complexity_points) VALUES ('Integrate Auth Service', 'PLANNED', 21);
INSERT INTO project_tasks (title, status, complexity_points) VALUES ('Backup Strategy Definition', 'PLANNED', 5);
INSERT INTO project_tasks (title, status, complexity_points) VALUES ('Log Aggregation Setup', 'PLANNED', 3);
INSERT INTO project_tasks (title, status, complexity_points) VALUES ('Monitor Endpoint Deployment', 'PLANNED', 8);
INSERT INTO project_tasks (title, status, complexity_points) VALUES ('Performance Benchmarking', 'PLANNED', 20);
INSERT INTO project_tasks (title, status, complexity_points) VALUES ('Security Patching Routine', 'PLANNED', 2);
INSERT INTO project_tasks (title, status, complexity_points) VALUES ('Documentation Finalization', 'PLANNED', 1)