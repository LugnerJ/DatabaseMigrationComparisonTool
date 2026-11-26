DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    profile_picture_url VARCHAR(2048),
    preferences_theme VARCHAR(50) DEFAULT 'light',
    preferences_notifications BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    failed_attempts INT DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INT DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planning',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[]
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    role VARCHAR(100) NOT NULL,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    assigned_by INT,
    permissions_level INT DEFAULT 1,
    is_primary_contact BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    assigned_to INT,
    title VARCHAR(500) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INT,
    actual_hours INT,
    priority INT DEFAULT 2,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocking_task_id INT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO projects (owner_id, project_name, description, status) VALUES (1, 'Alpha', 'Primary Project', 'active');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (1, 1, 'Initial Setup', 'in-progress');
INSERT INTO users (username, email, bio) VALUES ('dev_user_1', 'dev1@corp.com', 'Backend Developer');
INSERT INTO users (username, email, bio) VALUES ('dev_user_2', 'dev2@corp.com', 'Frontend Developer');
INSERT INTO users (username, email, bio) VALUES ('dev_user_3', 'dev3@corp.com', 'QA Engineer');
INSERT INTO users (username, email, bio) VALUES ('dev_user_4', 'dev4@corp.com', 'DevOps Engineer');
INSERT INTO projects (owner_id, project_name, description, status) VALUES (1, 'Beta', 'Secondary Project', 'active');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Database Schema Design', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'API Endpoint Creation', 'in-progress');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'UI Component Library', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Performance Tuning', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Security Audit', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Infrastructure Setup', 'in-progress');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'CI/CD Pipeline', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Monitoring Setup', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Logging Implementation', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Backup Configuration', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Network Config', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Firewall Rules', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Load Balancer', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Scalability Tests', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Resource Allocation', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Cost Optimization', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Data Migration Plan', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Documentation', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Integration Testing', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Deployment Strategy', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Rollback Plan', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Feature Flagging', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Observability Tools', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Alerting System', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Incident Response', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Capacity Planning', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Cloud Security', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'IAM Roles', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'VPC Setup', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'VPN Configuration', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Database Replica', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Read Replicas', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Caching Strategy', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Session Management', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'CDN Implementation', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Asset Optimization', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'SSL/TLS Configuration', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Domain Registration', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'DNS Configuration', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Mail Server Setup', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'SMTP Integration', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Queue Management', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Worker Processes', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Cron Job Setup', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'File Storage Setup', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Object Storage', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'CDN Integration', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Error Tracking', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'User Authentication', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Role Based Access', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Audit Logging', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Client Onboarding', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Project Reporting', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'API Documentation', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Unit Testing', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Integration Testing', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'E2E Testing', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Load Testing', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Stress Testing', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Security Testing', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'UAT Testing', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Release Management', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Production Deployment', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Post Mortem Review', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Training Manuals', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Admin Dashboard', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Billing Setup', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Payment Gateway', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Subscription Plans', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Email Templates', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Notification System', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Feedback Loop', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Customer Support', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Knowledge Base', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Community Forum', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'API Rate Limiting', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Security Headers', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'XSS Prevention', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'CSRF Protection', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Database Encryption', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Data Masking', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'GDPR Compliance', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Log Rotation', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Storage Lifecycle', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Performance Review', 'todo')