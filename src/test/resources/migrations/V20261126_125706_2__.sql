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
    account_balance DECIMAL(12, 2) DEFAULT 0.00,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT NOT NULL REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget DECIMAL(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'member',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users (username, email, account_balance) VALUES ('admin', 'admin@sys.local', 1000.00);
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Alpha', 'Primary Project', 50000.00);
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Setup DB', 'Initialize migration scripts');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INT DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO projects (owner_id, name, budget, status) VALUES (2, 'Beta', 25000.00, 'active');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'manager');
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (2, 'Code Review', 2);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (2, 'Unit Testing', 2);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (2, 'Deploy', 2);
UPDATE projects SET status = 'active' WHERE name = 'Alpha';
UPDATE users SET login_count = login_count + 1 WHERE username = 'admin';
UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Setup DB';
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Documentation', 'Write technical specs');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'QA', 'Final testing phase');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Deployment', 'Push to production');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Backups', 'Configure S3 sync');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Monitoring', 'Setup alerts');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Security Audit', 'Patch vulnerabilities');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Refactoring', 'Optimize queries');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Cleanup', 'Remove temporary files');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Sync', 'Global sync task');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Reporting', 'Generate monthly report');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'User Training', 'Conduct session');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'API Documentation', 'Swagger update');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'CSS cleanup', 'Remove unused selectors');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Image optimization', 'Compress assets');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Database Indexing', 'Add missing indexes');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Error logging', 'Enable Sentry');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Cache warmup', 'Prime Redis');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Header fix', 'Content-Security-Policy');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Validation', 'Form data sanitization');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'SEO', 'Meta tags update');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Auth', 'Add MFA logic');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'OAuth', 'Update providers');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Rate Limiting', 'Setup Nginx rules');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Load Balancer', 'Test failover');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'CDN', 'Cloudfront invalidation');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Unit test coverage', 'Reach 90 percent');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Integration tests', 'Selenium scripts');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Performance test', 'JMeter runs');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Accessibility', 'W3C compliance');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Mobile view', 'Responsive fix');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Browser support', 'IE11 deprecation');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Email templates', 'Mjml update');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Logging', 'Format as JSON');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Docker', 'Update base image');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Kubernetes', 'Scale deployment');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'CI/CD', 'Pipeline optimization');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Secrets management', 'HashiCorp Vault');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Analytics', 'Segment integration');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Data warehouse', 'Snowflake load');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Data lake', 'S3 ingestion');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'GraphQL', 'Schema stitch');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Message Queue', 'RabbitMQ retry logic');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Event sourcing', 'Audit trail design');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Hotfix', 'Patch critical bug');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Dependency scan', 'Audit NPM');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'License check', 'Verify OSI compliance');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Version bump', 'Upgrade dependencies');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Vendor lock-in', 'Remove dependencies');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Refactoring', 'Modularize code');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Cleanup', 'Delete unused files');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Git', 'Clean commit history');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Project structure', 'Move to src');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Configuration', 'Env variables');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Documentation', 'Readme update');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Build script', 'Minify JS');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Style guide', 'Lint configuration');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Contribution', 'Create guidelines');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Code of conduct', 'Add file');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'License', 'Add MIT');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Changelog', 'Add entries');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Issue template', 'Add markdown');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Pull request', 'Add template');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Project Board', 'Setup Kanban');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Milestones', 'Set dates');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Labels', 'Organize tags');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Wiki', 'Add tutorials');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Releases', 'Publish v1');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Feedback', 'User survey');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Dashboard', 'Admin view');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Search', 'Elastic integration');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Import', 'CSV support');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Export', 'Excel generator');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'PDF', 'Report printing');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Charts', 'Highcharts setup');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Graphs', 'D3 visualization');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Icons', 'FontAwesome setup');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Fonts', 'Google fonts');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Theme', 'Dark mode');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Settings', 'Preferences page');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Billing', 'Stripe integration');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Support', 'Zendesk widget');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Status page', 'Uptime monitoring');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Cache', 'Redis setup');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Session', 'Persistent store');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Storage', 'Minio setup');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Proxy', 'Nginx config');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Cert', 'SSL renewal');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'DNS', 'Cloudflare update');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'SMTP', 'Sendgrid setup');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'SMS', 'Twilio integration');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Push', 'Firebase');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Cleanup', 'Log rotation');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Backup', 'Database dump');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Disaster', 'Restore test');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Deployment', 'Final');
GRANT USAGE ON SCHEMA public TO service_app;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app