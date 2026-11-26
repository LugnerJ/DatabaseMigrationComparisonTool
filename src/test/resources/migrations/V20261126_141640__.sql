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
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    department_code VARCHAR(10),
    manager_id INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@example.com', 'System', 'Admin');
INSERT INTO projects (name, description, budget, status) VALUES ('Migration Project', 'Database schema update', 50000.00, 'Active');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Initial Setup', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Data Validation', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Final Review', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Cleanup', 4, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Testing', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Compliance Check', 5, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'User Training', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Security Audit', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Documentation', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Version Control', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Backup', 5, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Rollback Plan', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Performance Tuning', 4, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Cloud Deployment', 1, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Network Configuration', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Monitoring Setup', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Error Logging', 4, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'User Feedback', 5, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'API Documentation', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'UI Improvements', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Fix Bugs', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Refactor Code', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Unit Tests', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Integration Tests', 4, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Build Script', 5, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Release Planning', 1, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Stakeholder Meeting', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Infrastructure Provisioning', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Database Migration', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Schema Validation', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Data Import', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Data Cleanup', 4, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Security Patching', 5, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Email Integration', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Authentication Setup', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Authorization Matrix', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Audit Logging', 4, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Access Control', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Error Handling', 5, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Rate Limiting', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Caching Layer', 4, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Load Balancer', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'SSL Setup', 1, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Domain Mapping', 5, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'DNS Setup', 4, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'CDN Integration', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Storage Setup', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Queue Management', 1, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Background Workers', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Cron Jobs', 4, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Message Bus', 5, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Circuit Breaker', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Service Discovery', 1, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Containerization', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Orchestration', 4, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'CI Pipeline', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'CD Pipeline', 1, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Deployment Script', 5, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Rollback Script', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Monitoring Dashboard', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Alerting System', 4, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Incident Response', 1, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Support Process', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Documentation Site', 5, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Knowledge Base', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'FAQ Page', 4, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Helpdesk Setup', 1, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Service Desk', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Escalation Policy', 5, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'SLA Definition', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Reporting Tool', 4, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Analytics Integration', 1, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Data Warehouse', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'ETL Processes', 5, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Data Cleaning', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Data Quality Check', 4, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Dashboard Mockups', 1, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Report Templates', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Customer Import', 5, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Order Import', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Product Sync', 4, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Inventory Update', 1, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Stock Tracking', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Pricing Rules', 5, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Discount Logic', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Tax Calculation', 4, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Shipping Logic', 1, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Tracking API', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Payment Gateway', 5, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Refund Logic', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Invoice Generation', 4, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Receipt Email', 1, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Account Statement', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Portal Access', 5, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Password Reset', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Profile Settings', 4, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Notification Settings', 1, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Privacy Policy', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Terms of Service', 5, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'GDPR Compliance', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Cookie Notice', 4, 'Pending');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE