DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    department VARCHAR(100),
    job_title VARCHAR(100),
    phone_number VARCHAR(50),
    office_location VARCHAR(100),
    access_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'draft',
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 0,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT,
    version_label VARCHAR(50),
    created_by INTEGER REFERENCES users(id),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    effort_estimate INTEGER,
    actual_effort INTEGER,
    severity VARCHAR(20),
    attachment_path TEXT,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocked_reason TEXT,
    completed_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    can_edit BOOLEAN DEFAULT FALSE,
    can_delete BOOLEAN DEFAULT FALSE,
    is_manager BOOLEAN DEFAULT FALSE,
    notes TEXT,
    last_activity TIMESTAMP,
    notification_preference VARCHAR(20)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
INSERT INTO users (username, email, department, job_title) VALUES ('admin', 'admin@sys.local', 'IT', 'Administrator');
INSERT INTO users (username, email, department, job_title) VALUES ('dev1', 'dev1@sys.local', 'Engineering', 'Developer');
INSERT INTO projects (name, description, owner_id, status) VALUES ('Initial Project', 'Migration Project', 1, 'active');
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Setup Database', 'Configure initial schema', 2);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO users (username, email) VALUES ('temp1', 'temp1@test.local');
INSERT INTO users (username, email) VALUES ('temp2', 'temp2@test.local');
INSERT INTO users (username, email) VALUES ('temp3', 'temp3@test.local');
INSERT INTO users (username, email) VALUES ('temp4', 'temp4@test.local');
INSERT INTO users (username, email) VALUES ('temp5', 'temp5@test.local');
INSERT INTO users (username, email) VALUES ('temp6', 'temp6@test.local');
INSERT INTO users (username, email) VALUES ('temp7', 'temp7@test.local');
INSERT INTO users (username, email) VALUES ('temp8', 'temp8@test.local');
INSERT INTO users (username, email) VALUES ('temp9', 'temp9@test.local');
INSERT INTO users (username, email) VALUES ('temp10', 'temp10@test.local');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN language_code VARCHAR(5);
ALTER TABLE users ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users ADD COLUMN account_locked_until TIMESTAMP;
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN kpi_target NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN order_index INTEGER;
ALTER TABLE tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN flag_important BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE tasks ADD COLUMN dependency_ids TEXT;
ALTER TABLE tasks ADD COLUMN estimated_start_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN actual_start_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN work_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN remote_access BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN daily_standup_participation BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN special_access_flags TEXT;
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;