DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    user_metadata TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    created_by INT REFERENCES users_system(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_system(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INT,
    assigned_to INT REFERENCES users_system(user_id),
    due_date TIMESTAMP,
    task_notes TEXT
);
INSERT INTO users_system (username, email, user_metadata) VALUES ('admin_user', 'admin@sys.local', 'Super Admin');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Project', 50000.00, 'Active');
GRANT SELECT, INSERT, UPDATE ON users_system TO app_user_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_admin;
GRANT SELECT ON users_system TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Initial Setup', 1, 'Configure database environments');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Schema Migration', 2, 'Run initial schema scripts');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Documentation', 3, 'Write API documentation');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Testing Phase', 1, 'Unit and integration tests');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Final Deployment', 1, 'Deploy to production server');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Review Code', 2, 'Security audit of all modules');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Cleanup Temp', 3, 'Remove temporary development files');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Optimization', 2, 'Refactor complex queries');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Backup Setup', 1, 'Automate nightly dumps');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'UI Sync', 2, 'Verify frontend connectivity');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Client Demo', 1, 'Showcase functionality');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Bug Triage', 1, 'Sort incoming issues');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Hotfix Review', 2, 'Review patches');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Dependencies', 3, 'Update npm packages');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Performance Test', 1, 'Load testing');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Security Scan', 1, 'Static code analysis');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'User Training', 3, 'Create training materials');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Final Signoff', 1, 'Project manager approval');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'License Review', 2, 'Check compliance');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Logging Setup', 2, 'Configure ELK stack');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Monitoring', 1, 'Set alerts for CPU');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Scalability Study', 3, 'Estimate hardware needs');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Archiving', 3, 'Move legacy records');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Data Export', 2, 'Prepare migration scripts');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Compliance Check', 1, 'GDPR review');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Cache Strategy', 2, 'Implement Redis');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Auth Module', 1, 'OAuth2 integration');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'CSS Linting', 3, 'Cleanup stylesheets');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Refactoring', 2, 'Remove unused code');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Logo Update', 3, 'Change brand colors');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Email Templates', 2, 'Design transactional emails');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'API Throttling', 1, 'Add rate limits');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'SSL Setup', 1, 'Install certificates');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'DNS Update', 1, 'Propagate records');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Load Balancer', 1, 'Configure Nginx');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Database Indices', 1, 'Check query plans');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Connection Pool', 2, 'Tweak pgBouncer');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Error Handling', 2, 'Global middleware');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Validation', 2, 'Add Zod schemas');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Storybook', 3, 'Update component docs');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Unit Test Coverage', 1, 'Increase to 80%');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'E2E Tests', 1, 'Add Playwright flows');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Dependency Audit', 2, 'Run npm audit fix');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Build Script', 2, 'Optimize Dockerfile');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Secret Manager', 1, 'Vault integration');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'CDN Setup', 2, 'Cloudfront configuration');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Favicon', 3, 'Create assets');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Meta Tags', 2, 'Improve SEO');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Site Map', 3, 'Generate xml');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Robots Txt', 3, 'Configure index');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Locale Strings', 2, 'Setup i18n');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Font Optimization', 2, 'Subset fonts');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Lazy Loading', 2, 'Improve LCP');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Minification', 2, 'Enable Gzip/Brotli');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Static Assets', 3, 'Optimize SVGs');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Session Timeout', 2, 'Set to 30 mins');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Idle Handler', 3, 'Track activity');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Log Rotation', 2, 'Setup logrotate');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Health Endpoint', 1, 'Add /healthz');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Metrics Export', 1, 'Prometheus config');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Dashboard', 2, 'Grafana setup');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Alertmanager', 1, 'Slack integration');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Backup Testing', 1, 'Restore drill');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'DB Snapshot', 1, 'Check storage');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'VPC Peering', 2, 'Internal routing');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Firewall Rules', 1, 'Restrict access');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'SSH Keys', 1, 'Rotate keys');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'System Clock', 2, 'NTP sync');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Disk Space', 2, 'Clean tmp dirs');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Swap File', 3, 'Adjust size');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, ' Kernel Update', 2, 'Security patches');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Git Hook', 3, 'Pre-commit linting');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Code Style', 2, 'Prettier rules');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Changelog', 3, 'Generate md file');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Versioning', 1, 'Bump semver');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'CI/CD Pipeline', 1, 'GitHub Actions');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Artifact Storage', 2, 'S3 Bucket');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Rollback Strategy', 1, 'Zero downtime');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Blue/Green', 1, 'DNS switch');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Canary Release', 2, '5% traffic');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'A/B Testing', 2, 'Analytics track');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'User Feedback', 2, 'Email collector');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Contact Form', 2, 'Integrate SendGrid');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Newsletter', 3, 'Mailchimp setup');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Survey Link', 3, 'Typeform usage');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Privacy Policy', 1, 'Legal draft');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Terms of Service', 1, 'Legal draft');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Cookies Info', 1, 'Policy popup');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'GDPR Data', 2, 'Export tool');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Account Delete', 2, 'Cascade wipe');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Password Reset', 1, 'Token logic');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Email Verification', 1, 'OTP generation');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Two Factor Auth', 1, 'TOTP support');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Activity Log', 2, 'Database audit');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Rate Limiting', 1, 'IP blocklist');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'Bot Protection', 2, 'Recaptcha');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'CORS Policy', 1, 'Whitelist origin');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'CSP Header', 2, 'Secure script');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'XSS Protection', 1, 'Sanitization');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'SQL Injection', 1, 'Parameter binding');
INSERT INTO project_tasks (project_id, title, priority, task_notes) VALUES (1, 'End of List', 3, 'Migration successful');