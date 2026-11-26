DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data TEXT,
    bio TEXT,
    phone_number VARCHAR(50),
    department VARCHAR(100),
    role VARCHAR(50),
    address TEXT,
    city VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100),
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    category VARCHAR(100),
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    version INTEGER DEFAULT 1,
    metadata_info TEXT,
    tags TEXT,
    is_archived BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permissions VARCHAR(50),
    is_admin BOOLEAN DEFAULT FALSE,
    notes TEXT,
    last_accessed TIMESTAMP,
    contribution_count INTEGER DEFAULT 0,
    rating INTEGER,
    contract_type VARCHAR(50),
    work_location VARCHAR(100),
    hired_by VARCHAR(100),
    team_name VARCHAR(100),
    security_level INTEGER,
    is_verified BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    status VARCHAR(50),
    priority VARCHAR(20),
    effort_estimate INTEGER,
    actual_effort INTEGER,
    dependencies TEXT,
    milestone_name VARCHAR(100),
    is_billable BOOLEAN DEFAULT TRUE,
    created_by VARCHAR(100),
    tags TEXT,
    attachments TEXT,
    comments TEXT,
    task_category VARCHAR(100),
    task_type VARCHAR(50),
    quality_score INTEGER,
    reviewer_comments TEXT,
    revision_number INTEGER,
    is_deleted BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
ALTER TABLE users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN IF NOT EXISTS language_pref VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_required BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, role) VALUES ('admin', 'admin@system.local', 'superuser');
INSERT INTO projects (project_name, status) VALUES ('Initial Setup', 'active');
INSERT INTO project_tasks (task_name, status) VALUES ('Database Migration', 'in_progress');
COMMENT ON TABLE users IS 'Storage for system user entities and profile information';
COMMENT ON TABLE projects IS 'Main registry for company projects';
COMMENT ON TABLE project_tasks IS 'Granular task tracking for project deliverables';
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_due_date ON project_tasks(due_date);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_assignee ON project_tasks(assigned_to);