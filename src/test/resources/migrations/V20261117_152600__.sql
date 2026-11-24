DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    department VARCHAR(50),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address TEXT,
    city VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    owner_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_template BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(10) UNIQUE,
    manager_email VARCHAR(255)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER,
    assigned_by INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    is_urgent BOOLEAN DEFAULT FALSE,
    progress_percentage INTEGER DEFAULT 0,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    complexity_score INTEGER,
    status VARCHAR(20),
    tags TEXT[]
);

INSERT INTO users (username, email, full_name, department) VALUES ('admin_user', 'admin@org.com', 'System Admin', 'IT');
INSERT INTO projects (project_name, project_code, status) VALUES ('Migration Alpha', 'MA01', 'ACTIVE');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initial Schema Setup', 'IN_PROGRESS');

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

ALTER TABLE users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS login_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN IF NOT EXISTS timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE users ADD COLUMN IF NOT EXISTS preferences TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_modified_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reminder_enabled BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_project_members_user ON project_members(user_id);
CREATE INDEX idx_project_members_proj ON project_members(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);

COMMENT ON TABLE users IS 'User registry for the internal application';
COMMENT ON COLUMN users.email IS 'Primary contact email address';
COMMENT ON TABLE projects IS 'Main tracking table for company projects';
COMMENT ON COLUMN projects.budget IS 'Project budget in defined currency';
COMMENT ON TABLE project_tasks IS 'Granular tasks related to specific projects';