DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_readonly;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users_system(id),
    budget NUMERIC(12, 2) DEFAULT 0.00,
    deadline DATE,
    description TEXT,
    priority_code INTEGER DEFAULT 0
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_ref INTEGER REFERENCES projects(project_id),
    user_ref INTEGER REFERENCES users_system(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    permission_scope VARCHAR(50) DEFAULT 'read'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(id),
    task_title VARCHAR(500) NOT NULL,
    task_status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    priority_label VARCHAR(20) DEFAULT 'medium'
);
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users_system ADD COLUMN preferences_data TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category_tag VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER DEFAULT 1;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_admin;
INSERT INTO users_system (username, email, role_level) VALUES ('admin_root', 'admin@sys.local', 10);
INSERT INTO projects (project_name, owner_id, budget, category_tag) VALUES ('Alpha Deployment', 1, 50000.00, 'Infrastructure');
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Initialize Database Schemas', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Configure Networking Rules', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Set up Application Monitoring', 5);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Refactor Legacy Modules', 8);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Finalize Security Audit', 9);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Update Documentation', 1);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Execute Load Tests', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Performance Tuning', 6);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Prepare Migration Scripts', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Client Acceptance Testing', 7);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Deployment Preparation', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Rollback Plan Validation', 5);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Infrastructure Provisioning', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Backup Routine Creation', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'CI/CD Pipeline Updates', 6);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Log Aggregation Setup', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Error Tracking Integration', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Dashboard Configuration', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Team Access Review', 1);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Compliance Check', 5);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Vendor API Configuration', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'External Integration Setup', 7);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Database Indexing Review', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Query Optimization', 6);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Cache Strategy Analysis', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Dependency Update', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Test Coverage Increase', 8);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Code Style Standardization', 1);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Security Header Implementation', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Certificate Rotation', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Secret Management Rotation', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Log Retention Policy', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Data Anonymization Procedure', 5);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Service Mesh Configuration', 9);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Auto Scaling Logic', 6);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Load Balancer Adjustment', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Monitoring Alert Thresholds', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Capacity Planning Review', 5);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Disaster Recovery Drill', 8);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'User Training Session', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Knowledge Base Update', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'System Health Check', 1);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Third Party Audit', 7);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Final Sign-off', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Post-mortem Report', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Version Release Tagging', 1);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Deprecated Code Removal', 5);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Static Asset Minification', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Image Optimization', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'CDN Propagation Test', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Error Page Customization', 1);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'SEO Meta Tag Validation', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Cookie Policy Updates', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Analytics Implementation', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Session Timeout Adjustment', 1);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Token Revocation Logic', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'OAuth Provider Config', 5);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Password Policy Enforcement', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Multi-Factor Auth Setup', 6);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Email Template Branding', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Transactional Email Testing', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Bounce Rate Monitoring', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Queue Depth Management', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Message Bus Setup', 5);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Dead Letter Queue Handling', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Event Schema Registry', 6);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Distributed Tracing Integration', 8);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Feature Flag Toggle Setup', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Canary Deployment Config', 7);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Blue-Green Switching Logic', 7);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Reverse Proxy Configuration', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'SSL/TLS Cipher Audit', 5);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Content Security Policy Tweak', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'HSTS Policy Enablement', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Cross-Origin Resource Setup', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Rate Limiting Rules', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Geo-Fencing Logic', 5);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'CDN Cache Invalidation', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Dynamic Asset Routing', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Serverless Function Deploy', 5);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Storage Bucket Lifecycle', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'IAM Role Least Privilege', 6);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Virtual Network Isolation', 7);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Private Link Setup', 8);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Firewall Rule Review', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Audit Log Exfiltration', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Intrusion Detection Setup', 6);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Vulnerability Scanner Sync', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Compliance Reporting Tool', 5);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Regulatory Data Mapping', 7);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Backup Encryption Keys', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Data Retention Purge', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Search Index Optimization', 5);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Synonym Dictionary Upload', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Relevance Scoring Adjust', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Query Expansion Logic', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Autocomplete Performance', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Result Sorting Logic', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Facet Filtering Logic', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'UI Component Library Sync', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Cross-Browser Test Suite', 5);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Accessibility Compliance AA', 6);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Keyboard Navigation Fixes', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Color Contrast Adjustment', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Font Rendering Cleanup', 1);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Global Translation Setup', 7);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Timezone Conversion Fixes', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Locale Formatting Logic', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'RTL Support Validation', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Currency Symbol Handling', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Unit Conversion Logic', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Unit Test Suite Expansion', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Integration Test Scenarios', 5);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'E2E Test Automation', 8);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Performance Regression Test', 6);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Stress Testing Execution', 9);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Chaos Engineering Prep', 7);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Incident Response Review', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Status Page Update', 1);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Support Ticket Workflow', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Client Onboarding Guide', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Final Project Presentation', 5);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Resource Offboarding', 2);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'License Compliance Report', 3);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Technical Debt Review', 4);
INSERT INTO project_tasks (project_id, task_title, difficulty_rating) VALUES (1, 'Project Closure Ceremony', 1);