DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(500) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP,
    notes TEXT
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Alpha Project', 'Core architecture', 50000.00);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Schema Setup', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Authentication Module', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'API Documentation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'UI Component Library', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cloud Infrastructure', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Logging Implementation', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Error Handling', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Integration Tests', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Load Testing', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Release Planning', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Security Audit', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Performance Tuning', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Migration', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Backup Strategy', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'CDN Setup', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Email Service', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Search Indexing', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cache Layer', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Monitoring Setup', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Compliance Check', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Legal Review', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Onboarding', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Asset Management', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Content Strategy', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Network Security', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Clustering', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Redundancy', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Failover Testing', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cold Storage', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'API Rate Limiting', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'SSO Implementation', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'OAuth Provider', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Billing Integration', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Subscription Model', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Coupon Logic', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Tax Calculation', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Invoice Generation', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Refund Handling', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Webhook Listeners', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Event Queue', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Worker Processes', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Task Retry Logic', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Dead Letter Queue', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Health Checks', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Deployment Pipeline', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Env Management', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Secret Storage', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Git Hook Config', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Code Formatting', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Linting Rules', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Unit Tests Coverage', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Regression Suite', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'E2E Testing', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Performance Benchmarks', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Code Profiling', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Memory Leak Checks', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'CPU Usage Optimization', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Disk IO Tuning', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Network Latency', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Load Balancer Config', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'SSL/TLS Config', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Domain Mapping', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'DNS Management', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Static Asset CDN', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Image Compression', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Lazy Loading', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Bundle Splitting', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'CSS Purging', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'I18N Implementation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Accessibility Audit', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'SEO Meta Tags', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Robots.txt Setup', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Sitemap Generation', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Analytic Tracking', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'GTM Tagging', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Session Recording', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Feedback Forms', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Support Desk', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'KB Article Writing', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Community Moderation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Forum Setup', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Newsletter Signup', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Email Marketing', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'SMS Notification', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Push Notifications', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Profile Page', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Account Security', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Two Factor Auth', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Role Mapping', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Permissions Matrix', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Audit Log Export', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Privacy Policy', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cookie Consent', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Terms Of Service', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'GDPR Compliance', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'CCPA Readiness', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Export User Data', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Account Deletion', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Project Archiving', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Final Cleanup', 1);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20) DEFAULT NULL;
ALTER TABLE projects ADD COLUMN version VARCHAR(10) DEFAULT '1.0.0';
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER DEFAULT 1