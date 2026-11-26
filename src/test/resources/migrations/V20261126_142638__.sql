DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS project_admin;
DROP USER IF EXISTS project_editor;
CREATE USER project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE,
    phone_number VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES application_users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES application_users(user_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_rank INTEGER DEFAULT 0
);
GRANT SELECT, INSERT, UPDATE ON application_users TO project_admin;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO project_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO project_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_admin;
GRANT SELECT ON application_users TO project_editor;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_editor;
GRANT SELECT ON projects TO project_editor;
CREATE INDEX idx_user_username ON application_users(username);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO application_users (username, email) VALUES ('editor_user', 'editor@example.com');
INSERT INTO projects (owner_id, project_name, description, budget) VALUES (1, 'Main Infrastructure', 'Core system migration', 50000.00);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Initialize Database', 'completed', 5);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'User Authentication', 'in-progress', 4);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'API Documentation', 'pending', 1);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'UI Component Library', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Legacy Data Import', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Performance Tuning', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Security Audit', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Build Pipeline', 'completed', 3);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Container Orchestration', 'in-progress', 4);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Logging Implementation', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Backup Strategy', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Environment Setup', 'completed', 1);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Domain Verification', 'completed', 2);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'SSL Configuration', 'completed', 4);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Health Checks', 'in-progress', 3);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Metrics Monitoring', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Alerting System', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Cache Layer', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'CDN Integration', 'pending', 1);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Input Validation', 'in-progress', 5);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Error Handling', 'in-progress', 4);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Unit Test Coverage', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Integration Testing', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Deployment Automation', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Cost Analysis', 'pending', 1);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Vendor Management', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Stakeholder Reporting', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Project Charter', 'completed', 1);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Resource Allocation', 'in-progress', 4);
INSERT INTO project_tasks (project_id, title, status, severity_rank) VALUES (1, 'Risk Assessment', 'completed', 5)