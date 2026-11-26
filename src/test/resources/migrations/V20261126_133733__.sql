DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    progress_percentage INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level VARCHAR(20),
    tags TEXT[],
    is_urgent BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users(user_id),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN timezone VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN storage_bucket VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id UUID;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@enterprise.com', 'System Administrator');
INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Migration', 50000.00, 'IN_PROGRESS');
INSERT INTO project_tasks (title, project_id, priority_level) VALUES ('Setup VPC', 1, 'HIGH');
INSERT INTO project_tasks (title, project_id, priority_level) VALUES ('Configure Database', 1, 'CRITICAL');
INSERT INTO project_tasks (title, project_id, priority_level) VALUES ('Security Audit', 1, 'MEDIUM');
INSERT INTO project_tasks (title, project_id, priority_level) VALUES ('Data Sync', 1, 'LOW');
INSERT INTO project_tasks (title, project_id, priority_level) VALUES ('Frontend Build', 1, 'HIGH');
INSERT INTO project_tasks (title, project_id, priority_level) VALUES ('Backend API', 1, 'CRITICAL');
INSERT INTO project_tasks (title, project_id, priority_level) VALUES ('Testing phase', 1, 'MEDIUM');
INSERT INTO project_tasks (title, project_id, priority_level) VALUES ('User Acceptance', 1, 'LOW');
INSERT INTO project_tasks (title, project_id, priority_level) VALUES ('Deployment', 1, 'CRITICAL');
INSERT INTO project_tasks (title, project_id, priority_level) VALUES ('Maintenance', 1, 'LOW');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
CREATE INDEX idx_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_projects_manager_id ON projects(manager_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_tasks_due_date ON project_tasks(due_date);
CREATE INDEX idx_members_user_id ON project_members(user_id);
CREATE INDEX idx_tasks_priority ON project_tasks(priority_level);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_tasks_tags ON project_tasks USING GIN (tags);
COMMENT ON TABLE users IS 'Master storage for system users';
COMMENT ON TABLE projects IS 'Active enterprise project definitions';
COMMENT ON TABLE project_tasks IS 'Task breakdown for project tracking';
COMMENT ON COLUMN users.is_active IS 'Indicates if user can authenticate';
COMMENT ON COLUMN projects.budget IS 'Project budget in USD';
COMMENT ON COLUMN project_tasks.progress_percentage IS '0-100 completion scale';
SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM project_tasks;