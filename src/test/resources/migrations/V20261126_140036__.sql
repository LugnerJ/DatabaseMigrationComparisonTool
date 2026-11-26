DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    biography TEXT,
    profile_picture_url VARCHAR(512),
    theme_preference VARCHAR(50) DEFAULT 'light'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE,
    budget NUMERIC(15, 2),
    deadline DATE,
    priority_level INTEGER DEFAULT 1,
    tags TEXT[],
    CONSTRAINT fk_owner FOREIGN KEY (owner_id) REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(100) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER DEFAULT 1,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    title VARCHAR(255) NOT NULL,
    details TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE,
    severity VARCHAR(20) DEFAULT 'medium',
    version_number INTEGER DEFAULT 1,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_user FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;

GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_members_member_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO service_app;

INSERT INTO users (username, email, biography) VALUES ('admin', 'admin@system.local', 'System Administrator');
INSERT INTO projects (owner_id, project_name, description, budget) VALUES (1, 'Initial Project', 'Migration Setup', 10000.00);

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'Setup Infrastructure', 'Initialize database and permissions', 'in-progress' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'Verify Constraints', 'Ensure FK integrity', 'pending' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'Configure Users', 'Apply service_app roles', 'pending' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'Run Documentation', 'Auto generate documentation', 'pending' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'Unit Testing', 'Verify system functionality', 'pending' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'Load Balancing', 'Distribute server load', 'pending' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'Security Patching', 'Apply final security audit', 'pending' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'Backup Rotation', 'Configure daily backups', 'pending' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'Log Analysis', 'Configure central logging', 'pending' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'Monitoring Dashboard', 'Create Grafana integration', 'pending' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'Cache Invalidation', 'Configure Redis patterns', 'pending' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'Query Optimization', 'Review index efficiency', 'pending' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'API Documentation', 'Expose Swagger UI', 'pending' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'Email Templates', 'Configure SMTP relay', 'pending' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'Data Archive', 'Move old data to cold storage', 'pending' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'Audit Logs', 'Implement trigger-based auditing', 'pending' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'Deployment Scripts', 'Finalize CI/CD pipelines', 'pending' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'SSL Configuration', 'Renew certificates', 'pending' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'Session Management', 'Configure JWT expiration', 'pending' 
FROM projects WHERE project_name = 'Initial Project';

INSERT INTO project_tasks (project_id, title, details, status) 
SELECT project_id, 'Global Settings', 'Finalize application state', 'pending' 
FROM projects WHERE project_name = 'Initial Project'