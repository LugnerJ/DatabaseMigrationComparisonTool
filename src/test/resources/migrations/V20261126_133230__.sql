DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    department_code VARCHAR(10),
    is_public BOOLEAN DEFAULT FALSE,
    version_number INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_manager BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    tag_list TEXT,
    metadata_info TEXT
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (owner_id, name, budget, status) VALUES (1, 'Alpha Project', 50000.00, 'active');
INSERT INTO projects (owner_id, name, budget, status) VALUES (1, 'Beta Project', 75000.00, 'pending');
INSERT INTO projects (owner_id, name, budget, status) VALUES (1, 'Gamma Project', 20000.00, 'planning');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Database Schema Design', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'API Implementation', 80);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Frontend Development', 120);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Security Audit', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Performance Tuning', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Quality Assurance', 50);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'User Documentation', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Deployment Pipeline', 45);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Data Migration', 60);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Integration Testing', 70);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Beta Testing', 100);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Final Review', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'UI Refinement', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Client Feedback', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Bug Fixing', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Server Setup', 35);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Analytics Integration', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'SSL Certificate Setup', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Load Testing', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Compliance Check', 50);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Asset Optimization', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Translation Services', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Legal Review', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Backup Strategy', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Monitoring Setup', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Cloud Deployment', 60);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Cache Optimization', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Mobile Compatibility', 90);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Accessibility Audit', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Log Aggregation', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'API Versioning', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Database Sharding', 100);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Vendor Management', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'External API Hooks', 50);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Disaster Recovery Plan', 80);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Search Indexing', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Real-time Updates', 70);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Multi-tenancy Support', 150);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Cache Invalidation', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Message Queue Setup', 45);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'OAuth Integration', 55);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Image Processing', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'PDF Export', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Export Data Module', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Password Reset Flow', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Two-Factor Auth', 60);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Single Sign-on', 75);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Audit Logging', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Access Control List', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Role-Based Permissions', 50);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Bulk User Import', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Notification Service', 45);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Email Template Engine', 35);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Theme Customization', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Dark Mode Support', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Localized Interface', 50);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'SEO Configuration', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Social Media Sharing', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Analytics Dashboard', 60);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Webhooks Implementation', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'API Rate Limiting', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Data Encryption', 70);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Compression Algorithms', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Static Assets CDN', 35);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Automated Cleanup Job', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Workflow Engine', 100);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Document Versioning', 50);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'File Storage Management', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Reporting Engine', 80);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Data Visualization', 60);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Graph Generation', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Feedback Loop', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Chat Integration', 70);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'User Support Portal', 90);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Task Prioritization', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Resource Allocation', 50);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Timeline Planning', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Status Tracking', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Deadline Management', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Milestone Tracking', 35);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Cost Calculation', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Invoice Generation', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Payment Gateway Integration', 80);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Subscription Management', 50);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Credit Card Processing', 60);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Refund Handling', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Tax Calculation', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Currency Conversion', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Multi-region Support', 100);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Performance Monitoring', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Error Reporting', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Alerting System', 50);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Database Replication', 80);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Failover Configuration', 60);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Disaster Recovery Drill', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Log Retention', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Security Hardening', 50);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Penetration Testing', 70);
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_date DATE;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'pending'