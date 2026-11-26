DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    avatar_url TEXT,
    phone_number TEXT,
    date_of_birth DATE,
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    name TEXT NOT NULL,
    description TEXT,
    status TEXT NOT NULL DEFAULT 'active',
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role TEXT NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_manager BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    progress_percentage INTEGER DEFAULT 0,
    severity_level TEXT,
    tags TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO users (username, email) VALUES ('manager', 'manager@system.local');
INSERT INTO users (username, email) VALUES ('developer', 'dev@system.local');
INSERT INTO users_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO users_profiles (user_id, first_name, last_name) VALUES (2, 'Project', 'Manager');
INSERT INTO users_profiles (user_id, first_name, last_name) VALUES (3, 'John', 'Doe');
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Alpha Project', 'Core Infrastructure', 100000.00);
INSERT INTO projects (owner_id, name, description, budget) VALUES (2, 'Beta Project', 'Frontend Refactor', 50000.50);
INSERT INTO project_members (project_id, user_id, role, is_manager) VALUES (1, 2, 'Lead', TRUE);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Developer');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 3, 'Database Migration', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 3, 'Security Audit', 'Critical');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 3, 'UI Components', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 3, 'Testing', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 2, 'Planning', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 2, 'Review', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 1, 'Architecture', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 1, 'Documentation', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 1, 'Maintenance', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 2, 'Deployment', 'Critical');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 3, 'Bug Fixes', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 3, 'Refactoring', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 2, 'Cleanup', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 1, 'Compliance', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 1, 'Backup', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 2, 'Optimizations', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 3, 'Integration', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 3, 'Configuration', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 2, 'Monitoring', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 1, 'Logging', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 1, 'Health Checks', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 2, 'Cache Warmup', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 3, 'Index Tuning', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 3, 'Asset Minification', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 2, 'Access Control', 'Critical');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 1, 'Session Management', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 1, 'Encryption', 'Critical');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 2, 'SSL Renewal', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 3, 'API Versioning', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 3, 'GraphQL Schema', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 2, 'Message Queue', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 1, 'WebSocket Scaling', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 1, 'Blob Storage', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 2, 'Search Index', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 3, 'Data Warehouse', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 3, 'BI Dashboards', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 2, 'Audit Log', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 1, 'GDPR Compliance', 'Critical');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 1, 'Disaster Recovery', 'Critical');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 2, 'Load Balancing', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 3, 'CDN Integration', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 3, 'Rate Limiting', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 2, 'Webhook Listeners', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 1, 'Error Tracking', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 1, 'Metrics Collection', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 2, 'Alerting System', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 3, 'Log Rotation', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 3, 'Performance Tuning', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 2, 'Code Reviews', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 1, 'Unit Testing', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 1, 'Integration Testing', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 2, 'E2E Testing', 'Critical');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 3, 'Accessibility Audit', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 3, 'Browser Compatibility', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 2, 'Mobile Responsiveness', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 1, 'PWA Features', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 1, 'SEO Optimization', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 2, 'I18N Support', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 3, 'L10N Localization', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 3, 'Keyboard Navigation', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 2, 'Dark Mode', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 1, 'Font Optimization', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 1, 'Compression', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 2, 'Minification', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 3, 'Dependency Updates', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 3, 'Security Patches', 'Critical');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 2, 'Build Script', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 1, 'CI/CD Pipeline', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 1, 'Environment Config', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 2, 'Secrets Management', 'Critical');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 3, 'Local Development', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 3, 'Staging Environment', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 2, 'Production Environment', 'Critical');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 1, 'Rollback Plan', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 1, 'Hotfix Procedure', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 2, 'Release Notes', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 3, 'Versioning', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 3, 'Changelog', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 2, 'README Update', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 1, 'Wiki Documentation', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 1, 'API Docs', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 2, 'User Guide', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 3, 'Onboarding Docs', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 3, 'Contribution Guide', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 2, 'Style Guide', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 1, 'Design System', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 1, 'Brand Assets', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 2, 'Marketing Site', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 3, 'Blog Post', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 3, 'Newsletter', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 2, 'Email Templates', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 1, 'Push Notifications', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 1, 'SMS Gateway', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 2, 'Analytics SDK', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (1, 3, 'A/B Testing', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, severity_level) VALUES (2, 3, 'Feature Flags', 'High');