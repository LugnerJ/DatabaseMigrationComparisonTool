DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    manager_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    priority INTEGER,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@example.com', 'System', 'Admin');
INSERT INTO departments (name, location) VALUES ('Engineering', 'New York');
INSERT INTO projects (name, description, status, department_id) VALUES ('Alpha', 'Core System', 'Active', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Setup DB', 'Initialize schema', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Design API', 'Rest documentation', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Review Code', 'Security audit', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Test Module', 'Unit testing', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Deployment', 'Production build', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Documentation', 'User guides', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Refactoring', 'Optimize queries', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'UI Design', 'Mockups', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'UX Review', 'Feedback loop', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'QA Integration', 'End to end tests', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Security Patch', 'Vulnerability fix', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Backup Setup', 'Cron jobs', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Cache Config', 'Redis integration', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Load Balancing', 'Proxy setup', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Monitoring', 'Logging setup', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Email Server', 'SMTP config', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Auth Module', 'SSO integration', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Logging System', 'Error tracking', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Data Migration', 'Sync old data', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Asset Management', 'CDN setup', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Search Index', 'ElasticSearch', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Webhooks', 'Async callbacks', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Client Portal', 'Frontend client', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Admin Panel', 'Dashboard metrics', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Mobile API', 'Endpoints', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'File Upload', 'S3 storage', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Push Notifications', 'Firebase', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Payment Gateway', 'Stripe API', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Localization', 'i18n support', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Compliance', 'GDPR checks', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Performance Tuning', 'Query plan analysis', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Accessibility', 'WAI-ARIA', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'SEO Meta Tags', 'Social cards', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Social Login', 'OIDC setup', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Export PDF', 'Report generation', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Cron Cleanup', 'Temp file removal', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Billing Logic', 'Subscription calc', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Audit Log', 'Tracking changes', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Schema Update', 'Add new fields', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Data Cleanup', 'Sanitize tables', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Performance Bench', 'Response timing', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'API Throttling', 'Rate limits', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Session Timeout', 'Security hardening', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'CSRF Protection', 'Security headers', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Image Compression', 'Thumbnails', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Video Hosting', 'Transcoding', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Event Stream', 'Message broker', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Data Visualization', 'D3 charts', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Analytics Hook', 'Click tracking', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'User Feedback', 'Ratings widget', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Invite Friends', 'Referral system', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Subscription Plan', 'Tiers logic', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Promo Codes', 'Discount logic', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Email Templates', 'HTML styling', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Support Ticket', 'ZenDesk sync', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Knowledge Base', 'Wiki portal', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Community Forum', 'Discourse bridge', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Dark Mode', 'UI toggle', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Keyboard Shortcuts', 'A11y boost', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Bulk Edit', 'Multi-item update', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Batch Export', 'CSV/JSON download', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Multi-Tenancy', 'Row level isolation', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Feature Flag', 'Enable rollout', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Maintenance Mode', 'Landing page', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Terms Update', 'Checkbox requirement', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Cookie Policy', 'Consent manager', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'App Versioning', 'Release tagging', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Environment Var', 'Secret management', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Build Script', 'CI pipeline', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Linting Rules', 'Code quality', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Prettier Config', 'Formatting', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Git Hook', 'Pre-commit checks', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Dependency Update', 'Version bumps', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Type Definitions', 'TypeScript migration', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Node Modules', 'Optimize size', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Bundle Split', 'Lazy loading', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Tree Shaking', 'Unused code', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Image Optimization', 'WebP convert', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Minification', 'CSS and JS', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Gzip Compression', 'Server setting', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'CDN Caching', 'Edge nodes', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'SSL Renewal', 'LetsEncrypt', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'DNS Update', 'Cloudflare sync', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Firewall Rules', 'IP white-listing', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'VPN Access', 'Internal tunnel', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'SSH Keys', 'Admin access', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Log Rotation', 'Disk management', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Uptime Monitor', 'Status page', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Slack Integration', 'Alerts pipe', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'PagerDuty Setup', 'On-call shifts', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Documentation Site', 'Docusaurus', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Readme Update', 'Project setup guide', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'License File', 'MIT header', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Changelog', 'History of changes', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Contributing MD', 'PR instructions', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Code of Conduct', 'Community standards', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'End of Quarter', 'Reporting', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Final Review', 'Release sign-off', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Shutdown', 'Decommissioning', 4);