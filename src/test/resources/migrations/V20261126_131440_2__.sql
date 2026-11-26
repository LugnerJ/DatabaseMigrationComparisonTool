DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users_system(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    description TEXT,
    priority_level INTEGER DEFAULT 1,
    status_code VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    assigned_hours INTEGER DEFAULT 0,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    task_title VARCHAR(300) NOT NULL,
    task_details TEXT,
    estimated_days INTEGER,
    actual_days INTEGER,
    completion_percentage INTEGER DEFAULT 0,
    deadline TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users_system TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO users_system (username, email) VALUES ('admin_user', 'admin@internal.local');
INSERT INTO projects (project_name, owner_id, budget, status_code) VALUES ('Alpha Project', 1, 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Initial Analysis', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Development Phase', 20);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Quality Assurance', 10);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Final Review', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Deployment', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Documentation', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Refactoring', 8);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Database Optimization', 4);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Security Audit', 7);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'User Training', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Feedback Collection', 4);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Bug Fixes', 10);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Performance Testing', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Infrastructure Setup', 6);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Backup Strategy', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Logging Implementation', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Cache Strategy', 4);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'API Documentation', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Client Onboarding', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Support Setup', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Monitoring Setup', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Alerting Config', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Load Balancing', 4);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Scaling Review', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Disaster Recovery', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Data Migration', 10);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Compliance Check', 4);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Audit Log Review', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Version Control', 1);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Release Planning', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Environment Setup', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Dependency Management', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'License Review', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Code Review', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Unit Testing', 7);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Integration Testing', 8);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'UI Component Library', 10);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'State Management', 6);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Auth Integration', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Search Implementation', 4);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Profile Management', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Notification Service', 4);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Messaging System', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'File Upload System', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'External API Sync', 6);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Webhooks Config', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Dashboard Building', 7);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Reporting Tool', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Email Templates', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'User Permissions', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Role Management', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Settings Page', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Internationalization', 4);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Accessibility Fixes', 4);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Browser Compatibility', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Mobile Responsive', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'PWA Features', 4);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Offline Mode', 6);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Analytics Integration', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Tagging System', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Commenting System', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Rich Text Editor', 4);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Data Visualization', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Print Styles', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Favicon Setup', 1);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'SEO Meta Tags', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Social Media Sharing', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Error Handling', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Exception Reporting', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Request Throttling', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Rate Limiting', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Session Timeout', 1);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'CSRF Protection', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'XSS Prevention', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'SQL Injection Prevention', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Audit Trails', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Activity Log', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'User Metrics', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Heatmap Tracking', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'A/B Testing Config', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Experimentation', 4);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Feature Flags', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Kill Switches', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Health Checks', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Ping Monitoring', 1);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'uptime Check', 1);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Database Indexing', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Query Optimization', 4);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Connection Pooling', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Read Replicas', 4);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Write Master Config', 3);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'CDN Setup', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Asset Minification', 1);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Gzip Compression', 1);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'HTTP/2 Config', 1);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'SSL Certificate', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'TLS Version', 1);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Domain Mapping', 1);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'DNS Management', 1);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'Mail Server Config', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_days) VALUES (1, 'SMTP Setup', 1)