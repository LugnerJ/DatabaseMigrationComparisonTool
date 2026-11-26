DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_id VARCHAR(50) UNIQUE
);
CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    organization_id INTEGER REFERENCES organizations(id),
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department VARCHAR(100),
    hire_date DATE,
    salary_grade INTEGER,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    organization_id INTEGER REFERENCES organizations(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES user_profiles(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO organizations (name, industry, tax_id) VALUES ('Global Tech', 'Software', 'TAX-1001');
INSERT INTO user_profiles (organization_id, username, email, first_name, last_name) VALUES (1, 'admin_user', 'admin@example.com', 'System', 'Admin');
INSERT INTO projects (organization_id, title, budget, status) VALUES (1, 'Migration Alpha', 50000.00, 'In Progress');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Design Database Schema', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Review Security Policy', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Optimize Indexing', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Implement API', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Testing Phase', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Deploy to Staging', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Load Test', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Documentation', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Cleanup', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Final Sign-off', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Backups', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Security Audit', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Configuration', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Logs Setup', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Monitoring', 6);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Alerting', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'User Training', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Data Migration', 50);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Validation', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Performance Tuning', 12);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Cache Setup', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'SSL Setup', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Firewall Rules', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Domain Setup', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Email Integration', 6);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Cloud Sync', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'API Auth', 12);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Websockets', 16);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'CDN Setup', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Analytics', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Bug Fixes', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'UI Improvements', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'UX Review', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Accessibility', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Mobile Responsive', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Browser Comp', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Error Tracking', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Logging', 3);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Version Control', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Deployment Script', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Database Maintenance', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'API Versioning', 6);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Rate Limiting', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Schema Migration', 3);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Dependency Update', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Code Review', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Quality Assurance', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Stakeholder Demo', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Go-Live Preparation', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Post-Launch Support', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Client Feedback', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Maintenance', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Patch Management', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Capacity Planning', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Cost Analysis', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Audit Trails', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Data Redaction', 6);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Encryption Setup', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Key Rotation', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Access Control', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'SSO Integration', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'MFA Implementation', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Audit Logging', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Session Management', 3);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Token Refresh', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'API Gateway', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Load Balancer', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'DNS Management', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'SSL Certificates', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'WAF Setup', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'CDN Caching', 3);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Static Assets', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Global Traffic', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Regional Failover', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'High Availability', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Disaster Recovery', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Backup Testing', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Recovery Drills', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Uptime Reporting', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Performance Monitoring', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Error Reporting', 3);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'User Feedback Loop', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Feature Requests', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Product Roadmap', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Competitive Analysis', 6);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Market Research', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Target Audience', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Value Proposition', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Pricing Strategy', 6);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Sales Pitch', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Marketing Materials', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Social Media Setup', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'PR Release', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Launch Event', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Post-Launch Survey', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'ROI Analysis', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Lessons Learned', 6);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Report Generation', 4)