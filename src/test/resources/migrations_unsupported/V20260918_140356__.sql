DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS service_app_user;

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_picture_url VARCHAR(500),
    department VARCHAR(100),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    timezone VARCHAR(50),
    language_pref VARCHAR(10),
    internal_id UUID DEFAULT gen_random_uuid(),
    account_locked BOOLEAN DEFAULT FALSE,
    failed_login_count INT DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users_app(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE,
    priority INT DEFAULT 0,
    tags TEXT[],
    location_code VARCHAR(10),
    compliance_required BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INT REFERENCES users_app(user_id),
    due_date DATE,
    completion_percentage INT DEFAULT 0,
    severity VARCHAR(20),
    category VARCHAR(50),
    created_by INT REFERENCES users_app(user_id),
    is_milestone BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    blocker_id INT
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users_app(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(100),
    is_primary BOOLEAN DEFAULT TRUE,
    access_level VARCHAR(20),
    notification_enabled BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_app(user_id),
    joined_date DATE DEFAULT CURRENT_DATE,
    permission_level VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT,
    emergency_contact VARCHAR(200)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;

ALTER TABLE users_app ADD COLUMN IF NOT EXISTS last_updated_by INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS auto_renewal BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_expires_at TIMESTAMP WITH TIME ZONE;

INSERT INTO users_app (username, email, first_name, last_name) VALUES ('admin', 'admin@sys.com', 'System', 'Admin');
INSERT INTO projects (project_name, owner_id, budget) VALUES ('Main Project', 1, 50000.00);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Initial Setup', 1);
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (1, 1, 'Owner');

CREATE INDEX idx_users_email ON users_app(email);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_members_user ON project_members(user_id);

COMMENT ON TABLE users_app IS 'Stores information regarding application users';
COMMENT ON TABLE projects IS 'Stores project management metadata';
COMMENT ON COLUMN projects.budget IS 'Total allocated budget in USD';