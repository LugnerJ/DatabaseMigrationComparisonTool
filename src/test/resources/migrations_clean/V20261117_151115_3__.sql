DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_app;
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    account_status VARCHAR(50) DEFAULT 'active',
    department VARCHAR(100),
    job_title VARCHAR(100),
    bio TEXT,
    profile_picture_url VARCHAR(512),
    preferred_language VARCHAR(10),
    timezone VARCHAR(50),
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    project_status VARCHAR(50),
    priority_level INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    version_number INTEGER DEFAULT 1,
    tags TEXT[],
    repo_url VARCHAR(512)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    access_level INTEGER DEFAULT 1,
    notes TEXT,
    is_pending_invite BOOLEAN DEFAULT TRUE,
    last_contribution_date TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    priority VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocker_reason TEXT,
    milestone_id INTEGER,
    dependency_task_id INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_user_app;
INSERT INTO users (username, email, full_name, department) VALUES ('admin_sys', 'admin@corp.internal', 'System Administrator', 'IT');
INSERT INTO projects (project_name, owner_id, budget, tags) VALUES ('Migration Project', 1, 50000.00, ARRAY['legacy', 'database', 'migration']);
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'Initialize Schema', 'in-progress' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'Data Validation', 'pending' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'Deployment', 'pending' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'Post-Migration Cleanup', 'pending' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'Integration Tests', 'pending' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'Performance Tuning', 'pending' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'Documentation', 'pending' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'User Training', 'pending' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'Security Audit', 'pending' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'Compliance Reporting', 'pending' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'Backup Verification', 'pending' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'Log Rotation Config', 'pending' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'Monitoring Setup', 'pending' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'Alerting Config', 'pending' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'Network Optimization', 'pending' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'Load Balancing', 'pending' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'SSL Certificates', 'pending' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'Domain Mapping', 'pending' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'User Permissions', 'pending' FROM projects WHERE project_name = 'Migration Project';
INSERT INTO project_tasks (project_id, task_title, status) SELECT project_id, 'Final Go-Live', 'pending' FROM projects WHERE project_name = 'Migration Project'