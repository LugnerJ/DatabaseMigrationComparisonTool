DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_viewer;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    timezone VARCHAR(50) DEFAULT 'UTC',
    language_pref VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    task_details TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT ON project_members TO application_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Phase', 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Initial Setup', 1, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Security Review', 1, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database Migration', 2, 5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Load Testing', 3, 15);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Documentation', 2, 8);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'UI Mockups', 1, 12);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'API Integration', 2, 25);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Auth Module', 1, 18);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Logging System', 2, 6);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Backup Strategy', 3, 4);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Code Refactor', 2, 14);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Build Scripting', 1, 7);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Quality Assurance', 1, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Client Sync', 3, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Bug Triage', 2, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Release Prep', 1, 5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Post Mortem', 3, 3);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Cleanup', 3, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Training', 2, 8);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Final Approval', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Deployment', 1, 4);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Monitoring', 2, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Patching', 2, 5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Audit Log', 2, 6);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Access Control', 1, 9);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Compliance Check', 1, 11);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Vendor Sync', 3, 3);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Server Tuning', 2, 7);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Cache Strategy', 2, 5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Storage Expansion', 3, 4);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'License Review', 3, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'DNS Update', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'SSL Renewal', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Firewall Policy', 1, 3);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Email Relay', 2, 4);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'SMTP Auth', 2, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'VPN Access', 2, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'User Onboarding', 1, 3);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Role Definition', 1, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Metric Collection', 2, 5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Report Generation', 2, 4);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Export Utility', 2, 3);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'CSV Parsing', 3, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Data Validation', 1, 6);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Sanitization', 1, 4);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Indexing', 2, 3);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Vacuuming', 3, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Replication Check', 2, 5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Failover Test', 2, 8);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Recovery Plan', 1, 6);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Final Signoff', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Archiving', 3, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Session Timeout', 2, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Cookie Policy', 2, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Terms of Service', 1, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Privacy Policy', 1, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'FAQ Page', 3, 4);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Help Desk', 3, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Contact Form', 2, 3);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Newsletter', 3, 4);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'RSS Feed', 3, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Sitemap', 3, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Robots File', 2, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Favicon', 3, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Open Graph Tags', 2, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Twitter Cards', 2, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'SEO Meta', 2, 3);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Canonical Tags', 2, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Redirects', 2, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, '404 Page', 2, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, '500 Page', 2, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Favicon Path', 3, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Manifest File', 2, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Service Worker', 1, 8);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Offline Mode', 2, 5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Push Notifications', 1, 7);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Push Subscription', 1, 3);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Event Handlers', 2, 4);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'State Management', 1, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Store Actions', 1, 5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Reducer Logic', 1, 6);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Selector Logic', 2, 3);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Middleware', 2, 4);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'API Client', 1, 5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Axios Config', 1, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Intercepts', 2, 3);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Error Handling', 1, 4);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Logging Utility', 2, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Formatting', 3, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Unit Testing', 1, 12);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'E2E Testing', 1, 15);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Integration Test', 1, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Code Coverage', 2, 3);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Linting', 2, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Formatting Tools', 3, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Git Hook Config', 2, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'CI/CD Pipeline', 1, 8);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Deploy Script', 1, 3);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Environment Var', 2, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Secret Storage', 1, 2)