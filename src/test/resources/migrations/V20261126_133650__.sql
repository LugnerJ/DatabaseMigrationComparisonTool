DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS service_app;
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    bio TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_theme VARCHAR(50) DEFAULT 'light',
    notification_level INTEGER DEFAULT 1,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning',
    priority_rank INTEGER DEFAULT 0,
    client_name VARCHAR(200),
    department_code VARCHAR(10)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assigned VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER DEFAULT 0
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(300) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_effort_hours INTEGER,
    actual_effort_hours INTEGER,
    category VARCHAR(100),
    complexity_level SMALLINT DEFAULT 1
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!';
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON user_profiles TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT manager_role TO service_app;
INSERT INTO user_profiles (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (title, description, budget, status) VALUES ('Initial Migration', 'Setting up the base system', 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Schema Creation', 'Define all table structures');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Permission Setup', 'Grant roles and privileges');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Security Review', 'Validate role access');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Documentation', 'Write technical specs');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Testing', 'Unit test all queries');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Deployment', 'Release to production environment');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Audit Log', 'Enable tracking');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Backup Config', 'Setup daily dumps');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Performance Tuning', 'Index optimization');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Monitoring', 'Configure logs');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Cleanup', 'Remove temporary artifacts');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Validation', 'Verify data consistency');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Migration Report', 'Generate final summary');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Final Commit', 'Close migration ticket');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Verify Roles', 'Check role inheritance');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Setup Triggers', 'Configure auto-dates');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Check Constraints', 'Ensure data integrity');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Index Creation', 'Add search performance');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Table Maintenance', 'Analyze tables');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'User Sync', 'Import existing staff');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Mail Setup', 'Configure notifications');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'API Access', 'Grant credentials');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Logging System', 'Start audit trails');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Network Security', 'Secure public access');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Database Hardening', 'Close ports');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Cache Setup', 'Redis integration');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Load Test', 'Simulate heavy traffic');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Capacity Planning', 'Estimate growth');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Disaster Recovery', 'Offsite storage');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Compliance Check', 'GDPR standard');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Feature Flagging', 'Toggle deployment');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'UI Localization', 'Support locales');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Analytics Integration', 'Tracking pixels');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Session Management', 'Auth persistence');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Rate Limiting', 'Prevent abuse');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Error Handling', 'Logging services');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Third-party Integration', 'Vendor APIs');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Cloud Sync', 'S3 buckets');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'CDN Setup', 'Static assets');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Database Proxy', 'Read replicas');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'File Compression', 'Gzip/Brotli');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Search Engine', 'Elastic integration');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Security Headers', 'Content policies');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Cookie Security', 'HttpOnly flags');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Input Sanitization', 'Prevent XSS');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'SQL Injection Prevention', 'Prepared statements');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Auth Token Rotation', 'Security best practices');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Password Salting', 'Hashing upgrades');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Bot Detection', 'Honeypots');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Health Checks', 'Heartbeat probes');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Circuit Breakers', 'Resilience');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Queue Management', 'RabbitMQ');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Task Workers', 'Background processing');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Data Archival', 'Cold storage');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Retention Policies', 'Data privacy');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Audit Export', 'Reporting tool');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Dashboard Setup', 'Metrics view');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Alerting', 'Slack webhooks');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Incident Response', 'Playbooks');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Post-mortem', 'Review results');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Code Review', 'Peer feedback');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Deployment Automation', 'CI/CD pipeline');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Staging Environment', 'Testing zone');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Sandbox Setup', 'Sandbox account');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Data Masking', 'PII protection');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Anonymization', 'Data scrubbing');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Key Management', 'Vault integration');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Secrets Management', 'Environment vars');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Build Scripts', 'Webpack/Vite');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Dependency Update', 'NPM audit');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Asset Minification', 'Performance');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Database Refactoring', 'Schema evolution');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Documentation Sync', 'Swagger auto');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Unit Testing', 'Jest/Mocha');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Integration Testing', 'Cypress/Playwright');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Regression Testing', 'Coverage check');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Accessibility Audits', 'WCAG check');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Browser Compatibility', 'IE/Safari check');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Mobile Responsive', 'Media queries');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Dark Mode Support', 'UI polish');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Accessibility Labels', 'A11y ARIA');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Shortcut Keys', 'Efficiency');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Keyboard Navigation', 'UX focus');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Internationalization', 'i18n files');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Date Localization', 'Moment/Dayjs');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Currency Formatting', 'Number format');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Timezone Handling', 'UTC normalization');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Rich Text Editor', 'Quill/Draft');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Markdown Support', 'GFM rendering');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Export PDF', 'Report generation');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'CSV Import', 'Bulk data');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Profile Pictures', 'Avatar support');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Notification Bell', 'Live updates');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Search Bar', 'Real-time filtering');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Help Tooltips', 'User onboarding');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Tour Guide', 'Intro sequence');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Feedback Form', 'User input');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Survey Logic', 'Conditional fields');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'System Shutdown', 'Maintenance window');
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS total_milestones INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_by INTEGER REFERENCES user_profiles(user_id)