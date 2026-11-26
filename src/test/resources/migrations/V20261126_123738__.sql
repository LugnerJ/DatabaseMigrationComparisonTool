DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    CONSTRAINT fk_org FOREIGN KEY (org_id) REFERENCES organizations(org_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user_member FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_user_id INTEGER,
    task_title VARCHAR(500) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    priority INTEGER,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_user FOREIGN KEY (assigned_user_id) REFERENCES users(user_id)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO organizations (org_name) VALUES ('Tech Corp');
INSERT INTO projects (org_id, project_name) VALUES (1, 'Alpha Migration');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Initial Setup', 'COMPLETED');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Schema Creation', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Data Migration', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Validation', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'User Testing', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Documentation', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Final Review', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Release', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Maintenance', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Cleanup', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Backup', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Monitoring', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Scaling', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Security Audit', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Code Review', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Performance Tuning', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Load Testing', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Bug Fixing', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Feature Addition', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Refactoring', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Dependency Update', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'API Design', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'CI/CD Setup', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Environment Config', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Database Indexing', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Logging Implementation', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Error Handling', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Cache Strategy', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Authentication Logic', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Authorization Logic', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'UI Components', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Integration Tests', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Unit Tests', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'E2E Tests', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Smoke Tests', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Regression Tests', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Deployment Script', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Health Checks', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'SSL Config', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Domain Setup', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'DNS Update', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Storage Setup', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Network Policy', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Firewall Rules', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'IAM Role Setup', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Key Management', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Secret Rotation', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Alerting System', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Metrics Dashboard', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Log Aggregation', 'PENDING')