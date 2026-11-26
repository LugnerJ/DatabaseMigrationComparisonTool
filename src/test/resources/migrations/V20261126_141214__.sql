DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name VARCHAR(500) NOT NULL,
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    priority INTEGER DEFAULT 1,
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER,
    start_date TIMESTAMP WITH TIME ZONE,
    end_date TIMESTAMP WITH TIME ZONE,
    complexity_level INTEGER
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
INSERT INTO users (username, email, account_balance) VALUES ('admin_user', 'admin@corp.com', 1000.00);
INSERT INTO projects (owner_id, name, description, budget_limit) VALUES (1, 'Alpha Project', 'Core Infrastructure Migration', 50000.00);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Database Schema Setup', 'completed', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'API Integration', 'in-progress', 40);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Frontend Refactor', 'pending', 120);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Load Testing', 'pending', 20);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Security Audit', 'pending', 15);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Cloud Deployment', 'pending', 30);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Logging Implementation', 'pending', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Metrics Collection', 'pending', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Auth Module Update', 'pending', 25);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Performance Tuning', 'pending', 50);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Documentation', 'pending', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Testing Phase', 'pending', 60);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'UAT', 'pending', 40);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Bug Fixing', 'pending', 30);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Go-Live Prep', 'pending', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Post-Launch Support', 'pending', 100);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Legacy Cleanup', 'pending', 20);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Data Archiving', 'pending', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Team Training', 'pending', 15);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Client Reporting', 'pending', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Final Signoff', 'pending', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Compliance Review', 'pending', 20);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Backup Setup', 'pending', 8);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Monitoring Setup', 'pending', 12);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'CDN Configuration', 'pending', 6);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'SSL Renewal', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Network Optimization', 'pending', 15);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Security Hardening', 'pending', 25);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Container Optimization', 'pending', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'CI/CD Pipeline', 'pending', 20);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Build Scripting', 'pending', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Deprecation Logic', 'pending', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'API Documentation', 'pending', 15);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Version Control Cleanup', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Internal Wiki Update', 'pending', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Meeting Coordination', 'pending', 3);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Resource Allocation', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Vendor Sync', 'pending', 6);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Contract Review', 'pending', 8);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'License Management', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Hardware Provisioning', 'pending', 16);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Asset Tagging', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'System Audit', 'pending', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Data Validation', 'pending', 12);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Migration Scripting', 'pending', 25);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Rollback Strategy', 'pending', 8);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Disaster Recovery Test', 'pending', 12);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Change Control', 'pending', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Incident Response Plan', 'pending', 6);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Vendor SLA Review', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Customer Communication', 'pending', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Marketing Collateral', 'pending', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Press Release Draft', 'pending', 3);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Internal Memo', 'pending', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Q&A Prep', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Stakeholder Meeting', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Risk Assessment', 'pending', 8);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Gap Analysis', 'pending', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Strategy Alignment', 'pending', 6);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Goal Setting', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Performance Benchmarking', 'pending', 15);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Competitor Analysis', 'pending', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Trend Research', 'pending', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'User Feedback Analysis', 'pending', 8);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Feature Prioritization', 'pending', 6);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Roadmap Update', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Release Planning', 'pending', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Deployment Schedule', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Rollout Strategy', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Training Manual Update', 'pending', 12);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Help Desk Setup', 'pending', 6);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Support Tier Definition', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'SLA Tracking', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Incident Logging', 'pending', 3);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Feedback Loop', 'pending', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Retrospective', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Lessons Learned', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Knowledge Base Update', 'pending', 8);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Client Demo', 'pending', 3);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Acceptance Testing', 'pending', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Handover', 'pending', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Final Closure', 'pending', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Archival', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Security Review', 'pending', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Code Review', 'pending', 15);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Peer Review', 'pending', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Technical Debt Review', 'pending', 6);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Refactoring Plan', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Unit Testing', 'pending', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Integration Testing', 'pending', 12);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'End-to-End Testing', 'pending', 20);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Smoke Testing', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Regression Testing', 'pending', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'UI Testing', 'pending', 8);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'API Testing', 'pending', 6);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Performance Testing', 'pending', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Security Scanning', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Accessibility Review', 'pending', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Localization Prep', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Final Build', 'pending', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Deployment Prep', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Configuration Management', 'pending', 3);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Secret Management', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Environment Sync', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Cleanup', 'pending', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Monitoring', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Alerting', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Capacity Planning', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Resource Monitoring', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Cost Analysis', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Budget Forecasting', 'pending', 3);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Financial Reporting', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Audit Log Review', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Access Control Review', 'pending', 3);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Database Maintenance', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Server Patching', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Software Updates', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Firmware Updates', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Infrastructure Scale', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Network Refresh', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Cloud Cost Optimize', 'pending', 6);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Resource Cleanup', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Cleanup Temp Files', 'pending', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Log Rotation', 'pending', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'System Health Check', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Disk Cleanup', 'pending', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Cache Purge', 'pending', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Session Cleanup', 'pending', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Database Indexing', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Database Optimize', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Query Profiling', 'pending', 3);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Slow Query Analysis', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Schema Migration', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Table Normalization', 'pending', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Refactoring Entities', 'pending', 6);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Cleanup Dead Data', 'pending', 3);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Database Backup Check', 'pending', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Restore Testing', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Monitoring Dashboard', 'pending', 3);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Alert Notification Config', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Auto Scaling Rules', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Load Balancer Config', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'TLS Certificate Renew', 'pending', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'DNS Update', 'pending', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Domain Verification', 'pending', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Email Relay Config', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'SMTP Testing', 'pending', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Mail Template Design', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Notification Log', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Event Tracking', 'pending', 3);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Analytics Setup', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Reporting View Build', 'pending', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Export Format Setup', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'API Endpoint Auth', 'pending', 3);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Rate Limiting', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Throttle Logic', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'API Key Management', 'pending', 3);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Webhook Setup', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Payload Validation', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Error Handling', 'pending', 3);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Logging Implementation', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Request Trace', 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Dependency Update', 'pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Vulnerability Patch', 'pending', 3);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Build Test', 'pending', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Deployment', 'pending', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Smoke Test', 'pending', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Release', 'pending', 1)