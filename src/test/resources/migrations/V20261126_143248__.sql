DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    biography TEXT,
    profile_color VARCHAR(7) DEFAULT '#FFFFFF'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft',
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    external_reference VARCHAR(100),
    metadata_info TEXT
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(200) NOT NULL,
    task_details TEXT,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    progress_percentage INTEGER DEFAULT 0,
    labels TEXT[],
    attachment_url TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO users (username, email, biography) VALUES ('admin', 'admin@system.local', 'System Administrator');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Initial Setup', 'Database Migration Project', 10000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'DB Init', 'Initialize all tables', TRUE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Permissions', 'Set up roles', TRUE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Security', 'Audit encryption', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'API Integration', 'Connect to external API', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'UI Components', 'Create design tokens', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Load Testing', 'Execute benchmark', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Backups', 'Configure S3 sync', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Monitoring', 'Setup Prometheus', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Logging', 'Implement ELK stack', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Refactoring', 'Optimize queries', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Documentation', 'Update Wiki', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Error Handling', 'Global middleware', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Auth Module', 'JWT implementation', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Profile Page', 'Edit functionality', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Notification', 'Email templates', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Search Engine', 'Elasticsearch setup', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Validation', 'Form schema validation', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Export PDF', 'Generate reports', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Data Cleanup', 'Archive old records', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Caching', 'Redis integration', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Analytics', 'Page view tracking', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'SEO Meta', 'Update meta tags', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Dark Mode', 'Toggle theme', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Drag and Drop', 'Interface improvement', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Localization', 'i18n support', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Keyboard Shortcuts', 'Accessibility', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Image Upload', 'S3 client', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'File Validation', 'MIME type checks', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Version History', 'Git integration', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Audit Log', 'User activity tracking', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'API Rate Limiting', 'Throttling', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'CDN Integration', 'Cloudfront', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'SSL Renewal', 'LetsEncrypt', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Health Check', 'Heartbeat service', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Unit Tests', 'Jest coverage', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Integration Tests', 'Cypress flow', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'E2E Testing', 'Playwright suite', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Load Balancer', 'Nginx config', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Database Migration', 'Flyway scripts', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Cleanup', 'Delete tmp files', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Post Deployment', 'Smoke tests', FALSE);
INSERT INTO project_tasks (project_id, task_name, task_details, completed) VALUES (1, 'Final Verification', 'Product acceptance', FALSE);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE users ADD COLUMN locale VARCHAR(5);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN theme VARCHAR(20);
ALTER TABLE users ADD COLUMN last_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN slug VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN comment_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES users(user_id)