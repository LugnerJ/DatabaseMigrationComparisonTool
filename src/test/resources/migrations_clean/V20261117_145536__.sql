DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget INTEGER,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    tags VARCHAR(255)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_level INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity VARCHAR(20),
    category VARCHAR(50),
    created_by INTEGER REFERENCES users(user_id)
);
GRANT SELECT, INSERT, UPDATE ON users TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO projects (name, description, owner_id) VALUES ('System Migration', 'Database migration project', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Initial Setup', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Data Validation', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Schema Optimization', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Security Review', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Log Configuration', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Backup Routine', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Performance Tuning', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'User Auth Implementation', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Network Topology', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'API Documentation', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'CI/CD Pipeline', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Monitoring Setup', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Frontend Integration', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Edge Case Testing', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Dependency Update', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Translation Support', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Legacy Cleanup', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Asset Optimization', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Cache Management', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Email Templates', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Unit Testing', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Integration Tests', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Load Testing', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Accessibility Review', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Compliance Check', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Audit Logging', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Role Management', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Storage Strategy', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Data Seeding', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Refactoring', 1);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_comment TEXT;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_ids INTEGER[];