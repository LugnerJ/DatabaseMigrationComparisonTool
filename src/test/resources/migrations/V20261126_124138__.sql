DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    department_code VARCHAR(50),
    security_level INTEGER DEFAULT 1,
    phone_number VARCHAR(20),
    office_location VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    priority_rank INTEGER,
    description TEXT,
    client_name VARCHAR(255),
    is_internal BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE,
    hourly_rate NUMERIC(10, 2),
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title VARCHAR(500),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    feedback_notes TEXT,
    category VARCHAR(100),
    completion_percentage INTEGER
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
INSERT INTO users (username, email, department_code, security_level) VALUES ('admin_user', 'admin@corp.com', 'MGMT', 5);
INSERT INTO projects (project_name, budget, status) VALUES ('Database Migration', 50000.00, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Initial Schema Design', 8);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'User Table Setup', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Permission Configuration', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Security Review', 9);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'API Integration', 7);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Frontend Hookup', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Unit Testing', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Deployment Prep', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Performance Tuning', 8);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Final Documentation', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Client Walkthrough', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Data Backup', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Load Balancing', 7);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Cache Optimization', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Log Implementation', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Audit Trails', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Access Controls', 8);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Data Validation', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Email Notifications', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'UI Components', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'State Management', 7);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Routing Setup', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Environment Config', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'CI/CD Pipeline', 9);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Docker Packaging', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Kubernetes Manifests', 8);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Monitoring Setup', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Alerting Config', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Scalability Tests', 9);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Disaster Recovery', 7);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Data Migration Scripts', 8);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Schema Verification', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Dependency Audit', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Security Patches', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Version Upgrades', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Sanity Testing', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Integration Tests', 7);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'End-to-End Tests', 8);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Browser Compatibility', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Mobile Responsiveness', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Accessibility Review', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'SEO Setup', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Analytics Integration', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Cookie Management', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'GDPR Compliance', 8);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Terms of Service', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Privacy Policy', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Help Center Articles', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'FAQ Page', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Contact Form', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Form Validation', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Error Handling', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Request Throttling', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Rate Limiting', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Token Authentication', 7);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Refresh Tokens', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Logout Functionality', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'User Profile Edit', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Avatar Upload', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Image Compression', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'File Storage Integration', 7);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Cloud Bucket Policy', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Static Asset Serving', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'CDN Configuration', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'SSL Certificate Setup', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'DNS Management', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Email Server Setup', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Transactional Emails', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Newsletter Setup', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Subscription Billing', 9);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Stripe API Integration', 8);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Payment Webhooks', 7);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Invoice Generation', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Tax Calculation', 7);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Receipt Emails', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Refund Handling', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Dispute Management', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Dashboard Widgets', 7);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Chart Library Setup', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Data Export Feature', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'CSV Parsing', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'PDF Generation', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Report Scheduling', 7);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Email Delivery System', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Template Management', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Dynamic Mail Merging', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Template Previewing', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'A/B Testing UI', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'User Preferences', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Theme Customization', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Dark Mode Support', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Language Translation', 8);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Localization Files', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'RTL Support', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Timezone Handling', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Cache Clearing Tool', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Database Maintenance', 7);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Vacuuming Strategy', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Index Monitoring', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Connection Pooling', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Read/Write Splitting', 8);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Replication Setup', 9);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Health Check Endpoint', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Metrics Exposure', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Prometheus Config', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Grafana Dashboards', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Incident Response', 8);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'On-call Rotation', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Slack Integration', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'PagerDuty Setup', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Post-mortem Template', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Knowledge Base', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'API Documentation', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Swagger UI Setup', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Client SDK Generation', 7);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Webhooks Documentation', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'API Changelog', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Support Ticket System', 8);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Internal Chat System', 9);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'File Sharing', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Search Indexing', 7);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Full Text Search', 8);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Autocomplete Setup', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Query Optimization', 7);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Result Sorting', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Filter Implementation', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Pagination Logic', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'API Versioning', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Deprecation Warning', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Breaking Change Log', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Data Purge Policy', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Legal Review', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'External Audit', 7);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Compliance Reporting', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Final Sign-off', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Project Closing', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Success Metrics', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Post-Launch Survey', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'User Feedback Analysis', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Feature Roadmap Plan', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Budget Reconciliation', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Resource Offboarding', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'System Handover', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Training Material', 6);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Developer Workshop', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Project Archive', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Clean up Staging', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Final Backup Verification', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Decommission Resources', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Send Thank You Note', 1);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Internal Celebration', 1);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Future Planning', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'New Project Kickoff', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Retrospective Meeting', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Lessons Learned Doc', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Update Case Studies', 5);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Update Website', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Social Media Post', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Email Campaign', 4);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Newsletter Update', 3);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Announce to Staff', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Final Check', 2);
INSERT INTO project_tasks (project_id, task_title, complexity_score) VALUES (1, 'Done', 1);