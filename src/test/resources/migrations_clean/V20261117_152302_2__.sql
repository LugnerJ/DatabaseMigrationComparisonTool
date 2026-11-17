DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_editor;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    profile_bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(5),
    timezone VARCHAR(50),
    notification_settings INTEGER DEFAULT 0,
    two_factor_enabled BOOLEAN DEFAULT FALSE,
    avatar_url TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    category_id INTEGER,
    client_name VARCHAR(200),
    department_id INTEGER,
    tags VARCHAR(500)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    is_billable BOOLEAN DEFAULT TRUE,
    created_by INTEGER REFERENCES users(user_id),
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    milestone_id INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_editor;
GRANT SELECT ON projects TO app_user_editor;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
INSERT INTO users (username, email, account_level) VALUES ('admin_root', 'root@system.local', 99);
INSERT INTO projects (project_name, status) VALUES ('Initial Infrastructure Setup', 'ACTIVE');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Database Migration Scripting', 1, 'IN_PROGRESS');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Auth Module Implementation', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Security Audit', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Performance Tuning', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('UI Component Library', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Logging Service', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Email Notification Service', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Payment Gateway Integration', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Unit Testing Framework', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('API Documentation', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Docker Containerization', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Continuous Integration Pipeline', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Code Review Process', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Schema Validation Rules', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Data Backup Policy', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Disaster Recovery Planning', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Compliance Checklists', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('GDPR Privacy Settings', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Scalability Load Testing', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Edge Case Handling', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Exception Management', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Client Reporting Tools', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('System Monitoring Setup', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Infrastructure As Code', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('User Role Configuration', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Entity Relationship Mapping', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Index Optimization', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Transaction Isolation Study', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Memory Leak Investigation', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Deployment Script Refactoring', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Access Control Lists', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Audit Log Integration', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Encryption At Rest', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Token Refresh Mechanism', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Session Management Strategy', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Rate Limiting Logic', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Static Resource Optimization', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Global CDN Configuration', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Browser Compatibility Review', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Keyboard Accessibility Audit', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Internationalization Support', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Localization Strings Export', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Help Center Content Creation', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Support Ticket Workflow', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('CRM System Integration', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Analytics Dashboard Setup', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Daily Report Automation', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Weekly Sprint Review', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Retrospective Meeting', 1, 'PENDING');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Internal Documentation Wiki', 1, 'PENDING')