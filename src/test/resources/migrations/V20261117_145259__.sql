DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS api_user_admin;
DROP USER IF EXISTS api_user_readonly;
CREATE USER api_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER api_user_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'viewer',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    deadline TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO api_user_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO api_user_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO api_user_admin;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@system.local');
INSERT INTO projects (project_name, owner_id, budget) VALUES ('Main Alpha Project', 1, 50000.00);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Initial Setup', 'Database migration task', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'UI Design', 'Design the login screen', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Security Review', 'Validate encryption', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'API Integration', 'Connect to external gateway', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Documentation', 'Write the technical spec', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'QA Testing', 'Run unit tests', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Deploy Stage', 'Prepare for staging environment', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Performance Audit', 'Check indexing strategy', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Refactor Auth', 'Cleanup session management', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Optimize Queries', 'Slow join performance fix', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Final Build', 'Build release artifacts', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Cleanup', 'Remove temporary logs', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Post Mortem', 'Discuss failures', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Backup', 'Secure offsite storage', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Update Dependencies', 'Update libraries', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Client Sync', 'Update progress reporting', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Training', 'Onboard new staff', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Bug Fix 1', 'Header alignment', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Bug Fix 2', 'Button color contrast', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Bug Fix 3', 'Broken link fix', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Research', 'Market analysis', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Feedback', 'User survey', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Legal', 'Contract review', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Compliance', 'GDPR checklist', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Inventory', 'Asset tagging', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Networking', 'VLAN setup', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Mail Server', 'Setup relay', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'DNS Update', 'Propagate changes', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Cache Flush', 'Clear Redis', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Log Rotation', 'Configure crontab', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Audit Trails', 'Ensure visibility', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Access Control', 'LDAP sync', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Key Rotation', 'Renew certs', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Version Control', 'Git flow update', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Code Review', 'Peer feedback', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'CI/CD Pipeline', 'Jenkins fix', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Unit Testing', 'Jest configuration', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Integration Test', 'E2E flow check', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Staging Push', 'Deploy build 102', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Production Sync', 'Final release', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Hotfix', 'Critical patch', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Support Ticket', 'Answer user query', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Service Bus', 'Messaging queue', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Load Balancer', 'Nginx tweak', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Database Sharding', 'Cluster scale', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Backups Test', 'Restore verification', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Monitoring', 'Prometheus setup', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Alerting', 'PagerDuty sync', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Dashboard', 'Grafana layout', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Metrics Analysis', 'Monthly report', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Resource Plan', 'Hiring needs', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Team Building', 'Office event', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Strategy Meeting', 'Next quarter planning', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Budgeting', 'Review expenses', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Vendor Sync', 'Discuss rates', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Hardware Purchase', 'Buy servers', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Lease Renewal', 'Office space', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Internet Upgrade', 'Fiber link', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Desk Setup', 'Ergonomics', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Welcome Kit', 'New hire pack', 1);
ALTER TABLE users ADD COLUMN last_ip VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN environment VARCHAR(20) DEFAULT 'production';
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(10) DEFAULT 'dark';
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 1);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(5, 1);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN block_reason VARCHAR(255);
ALTER TABLE projects ADD COLUMN deadline_date TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE projects ADD COLUMN department VARCHAR(50);
ALTER TABLE users ADD COLUMN language VARCHAR(5) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN component_name VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(200);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'private';
ALTER TABLE users ADD COLUMN internal_role VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN registration_source VARCHAR(50);
ALTER TABLE projects ADD COLUMN customer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN incident_type VARCHAR(50);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20) DEFAULT 'low';
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE users ADD COLUMN ip_whitelist VARCHAR(500);
ALTER TABLE projects ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN deployment_group VARCHAR(50);
ALTER TABLE users ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN security_question_index INTEGER;
ALTER TABLE projects ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN work_item_type VARCHAR(20);
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE users ADD COLUMN referral_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN display_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN launch_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20) DEFAULT 'standard';
ALTER TABLE project_tasks ADD COLUMN impact_area VARCHAR(50);
ALTER TABLE users ADD COLUMN last_active_device VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE users ADD COLUMN preferred_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(10);
ALTER TABLE users ADD COLUMN access_expiry TIMESTAMP;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN custom_flags INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN alert_preference VARCHAR(20) DEFAULT 'email';
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_id VARCHAR(50);