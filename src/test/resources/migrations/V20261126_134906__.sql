DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reader_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reader_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    phone_number VARCHAR(20),
    department VARCHAR(100),
    office_location VARCHAR(100),
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER,
    status_code VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    external_reference_id VARCHAR(50),
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[]
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER,
    is_primary_contact BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    category VARCHAR(50),
    severity VARCHAR(20),
    sequence_number INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app;
GRANT SELECT ON TABLE users TO reader_app;
GRANT SELECT ON TABLE projects TO reader_app;
GRANT SELECT ON TABLE project_members TO reader_app;
GRANT SELECT ON TABLE project_tasks TO reader_app;
INSERT INTO users (username, email, department) VALUES ('admin_user', 'admin@company.com', 'IT');
INSERT INTO projects (name, description, owner_id) VALUES ('Alpha Project', 'Core Infrastructure', 1);
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Setup DB', 'Initialize base schema');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Setup API', 'Configure routes');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Security Audit', 'Perform initial scan');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Documentation', 'Write technical specs');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Testing', 'Run unit tests');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Deployment', 'Push to staging');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Monitoring', 'Configure alerts');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Backups', 'Setup cron jobs');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Training', 'Onboard new staff');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Cleanup', 'Remove temporary files');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Scaling', 'Optimize resource load');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Review', 'Check performance metrics');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Finalizing', 'Prepare production build');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Migration', 'Complete data transfer');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Optimization', 'Index maintenance');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Security Hardening', 'Close unused ports');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'User Acceptance', 'Gather feedback');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Support', 'Resolve tickets');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Patching', 'Apply latest updates');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Analytics', 'Review user behavior');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Reporting', 'Automate monthly logs');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Refactoring', 'Improve code clarity');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'CI/CD Pipeline', 'Update build steps');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Logging', 'Implement centralized logs');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Caching', 'Configure Redis');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Load Balancer', 'Adjust target group');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Domain Setup', 'Verify DNS settings');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'SSL Renewal', 'Configure auto-renewal');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'User Profiles', 'Add avatar support');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Settings', 'Persist user choices');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Notifications', 'Integration with SMTP');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Authentication', 'Setup OAuth2 flows');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Permissions', 'Role-based access');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Input Validation', 'Server-side checks');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Database Migrations', 'Versioning scripts');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Health Checks', 'Heartbeat endpoint');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Rate Limiting', 'Prevent DDOS');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Error Handling', 'Global middleware');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'File Storage', 'Cloud integration');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Search Engine', 'Full text indexing');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Internationalization', 'Add locale support');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Accessibility', 'Screen reader support');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Mobile UI', 'Responsive tweaks');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Theme Engine', 'Dark mode support');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Analytics Tracking', 'Hook events');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'API Documentation', 'Swagger generator');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Unit Tests', 'Increase coverage');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Load Testing', 'Simulate traffic');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Security Audits', 'Vendor review');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Performance Tuning', 'Query optimization');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Disaster Recovery', 'Offsite storage');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Compliance', 'GDPR checks');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'User Onboarding', 'Welcome flow');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'In-App Help', 'Tooltip overlay');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Activity Feeds', 'Follow logic');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Realtime Updates', 'Websocket server');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Bulk Imports', 'CSV parser');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Export Features', 'PDF generator');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Audit Trails', 'Immutable logs');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'API Keys', 'Key management');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Webhook Support', 'Event callback');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Batch Processing', 'Queue worker');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Data Anonymization', 'Obfuscate logs');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Client Side Cache', 'LocalStorage sync');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'State Management', 'Redux slice');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Form Validation', 'Client rules');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'CSS Modules', 'Style scoping');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Asset Compression', 'Optimize images');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Lazy Loading', 'Component chunks');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Error Reporting', 'Sentry hooks');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Analytics Sync', 'Batch send');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Offline Mode', 'Service worker');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Session Timeout', 'Auto logout');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Profile Pictures', 'Cropping UI');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Dark Mode Switch', 'Toggle logic');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Email Templates', 'MJML code');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Password Reset', 'Secure tokens');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Account Deletion', 'Data wipe');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Terms of Service', 'Update modal');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Privacy Policy', 'Footer link');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Support Desk', 'Ticket system');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Feature Flags', 'Launchdarkly');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'A/B Testing', 'Variant metrics');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Market Analysis', 'Benchmark study');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'User Interviews', 'Record insights');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Design System', 'Build library');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Component Testing', 'Jest snapshot');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Storybook', 'Documentation');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Accessibility Audit', 'WCAG 2.1');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'SEO Meta Tags', 'Social preview');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Site Map', 'Generate XML');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Robots.txt', 'Search block');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Favicon', 'Multi resolution');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Web Manifest', 'PWA config');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Social Media Share', 'Open graph');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Cookie Banner', 'Compliance UI');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Legal Footer', 'Disclaimer text');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Final Release', 'Merge main');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Post-Mortem', 'Analysis doc');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Celebration', 'Team lunch');