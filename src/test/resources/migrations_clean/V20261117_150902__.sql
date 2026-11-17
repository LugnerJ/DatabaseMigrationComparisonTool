DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE DEFAULT CURRENT_DATE,
    deadline DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    company_identifier VARCHAR(100),
    tags TEXT[]
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permissions_level INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    difficulty_rating INTEGER DEFAULT 1,
    category VARCHAR(100),
    audit_log_reference VARCHAR(255)
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (project_name, owner_id, status) VALUES ('Initial Project', 1, 'active');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'admin');
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Setup DB', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Refactor Queries', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Security Review', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Performance Tuning', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Documentation', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'CI/CD Pipeline', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Code Review', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Unit Testing', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Integration Testing', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Deployment', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Monitoring', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Logs Analysis', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Backup Strategy', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Disaster Recovery', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'User Auth Implementation', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'OAuth Integration', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'API Documentation', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Frontend Setup', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'State Management', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'UI Components', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Style Guide', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Accessibility Check', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'SEO Setup', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Analytics Setup', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Form Validation', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Asset Optimization', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Email Templates', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Payment Gateway', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Subscription Logic', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Notifications', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Webhooks', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Redis Cache', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Queue Management', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Worker Processes', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Load Balancing', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'CDN Config', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'SSL Renewal', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Health Checks', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Audit Logs', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Role Management', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'File Uploads', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Image Processing', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Search Indexing', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'GraphQL API', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Rate Limiting', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Data Migration', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Schema Design', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Index Optimization', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Query Profiling', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Vacuuming Strategy', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Connection Pooling', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Transaction Integrity', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Multi-tenancy Setup', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Internationalization', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Timezone Handling', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Localization Files', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Error Tracking', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Log Aggregation', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Metrics Dashboard', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Alerting System', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'SLA Management', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Maintenance Mode', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Feature Flags', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'A/B Testing', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Beta Program', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'User Onboarding', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Tutorials', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Help Center', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'FAQ Page', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Contact Form', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Admin Panel', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Analytics Report', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'User Management', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Settings Page', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Profile Edit', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Security Logs', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Session Management', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Password Reset', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Account Activation', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Two-Factor Auth', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Rate Limiting Log', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'IP Whitelisting', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Data Retention', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'GDPR Compliance', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Cookies Consent', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Privacy Policy', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Terms of Service', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Support Tickets', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Live Chat', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Bot Integration', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Webhook Receiver', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Public API', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Developer Portal', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Version Control', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Semantic Versioning', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Change Log', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Release Notes', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Deployment Script', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Rollback Strategy', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Environment Variables', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Config Management', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Build Tooling', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Dependency Update', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Refactoring', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Legacy Cleanup', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Tech Debt Payoff', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Final Review', 1)