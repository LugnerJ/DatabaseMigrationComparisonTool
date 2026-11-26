DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_manager;
DROP USER IF EXISTS app_user_reporter;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    user_metadata TEXT,
    department VARCHAR(50),
    role_level INTEGER DEFAULT 1,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE,
    priority_rank INTEGER,
    status_tag VARCHAR(30)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date DATE,
    access_level VARCHAR(20),
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_score INTEGER,
    task_type VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    ip_address_log VARCHAR(45)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_role VARCHAR(50),
    allocation_percentage INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_manager;

GRANT SELECT ON users TO app_user_reporter;
GRANT SELECT ON projects TO app_user_reporter;
GRANT SELECT ON project_members TO app_user_reporter;
GRANT SELECT ON project_tasks TO app_user_reporter;
GRANT SELECT ON task_comments TO app_user_reporter;
GRANT SELECT ON project_assignments TO app_user_reporter;

ALTER TABLE users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_ref_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS validation_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS sentiment_score REAL;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2);

INSERT INTO users (username, email, department) VALUES ('admin_user', 'admin@corp.com', 'IT');
INSERT INTO projects (project_name, project_code, owner_id) VALUES ('Alpha Migration', 'MIG-001', 1);

INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Initial Schema Design', 'Planning', 5);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'User Management Setup', 'Security', 8);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Permission Refactoring', 'Security', 7);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Data Consistency Audit', 'Quality', 9);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Backup Strategy Implementation', 'Operations', 6);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Log Rotation Config', 'Operations', 3);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Load Testing', 'Quality', 10);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Reporting Engine Hookup', 'Dev', 4);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Cache Warmup', 'Performance', 5);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'API Integration', 'Dev', 8);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'CSS Theming', 'Frontend', 2);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Accessibility Review', 'Quality', 4);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Localization', 'Dev', 3);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Unit Test Coverage', 'Quality', 6);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'End-to-End Test Suite', 'Quality', 8);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Deployment Scripting', 'DevOps', 7);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'CI/CD Pipeline Fixes', 'DevOps', 5);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Monitoring Setup', 'Ops', 6);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Security Patching', 'Security', 9);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Cleanup Old Assets', 'Maintenance', 2);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Final Release Prep', 'Management', 3);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Post-Release Support', 'Support', 5);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Knowledge Base Updates', 'Doc', 4);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Code Review Phase 1', 'Quality', 5);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Code Review Phase 2', 'Quality', 5);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Refactoring Legacy Code', 'Dev', 9);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Database Index Optimization', 'Performance', 7);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Query Profiling', 'Performance', 6);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Server Tuning', 'Operations', 8);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Network Topology Audit', 'Network', 4);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Auth Token Refresh Fix', 'Security', 7);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Logging Aggregation', 'Ops', 5);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Audit Trail Validation', 'Security', 6);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Third-party API Sync', 'Integration', 8);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Message Queue Setup', 'Dev', 7);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Error Tracking Service', 'DevOps', 4);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Worker Process Balancing', 'Performance', 5);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Storage Cleanup Task', 'Ops', 3);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'SSL Certificate Renewal', 'Security', 2);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Domain Verification', 'Ops', 1);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'User Profile Sync', 'Dev', 3);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Analytics Integration', 'Marketing', 4);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Conversion Tracking', 'Marketing', 5);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'AB Testing Setup', 'Marketing', 6);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Feature Flag Toggle', 'Dev', 3);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Inventory System Sync', 'Integration', 9);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Warehouse Logic Update', 'Dev', 7);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Shipping Vendor Integration', 'Integration', 8);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Tax Calculation Logic', 'Finance', 9);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Payment Gateway Patch', 'Finance', 7);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Refund Process Automation', 'Finance', 8);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Email Template Update', 'Design', 2);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'SMS Notification Service', 'Dev', 5);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Push Notification Test', 'Quality', 3);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Mobile App Build Sync', 'Dev', 6);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Version Control Cleanup', 'Maintenance', 2);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Repo Permissions Audit', 'Security', 4);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Service Mesh Deployment', 'Infrastructure', 9);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Database Partitioning', 'Performance', 10);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Cloud Storage Mig', 'DevOps', 7);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Edge CDN Config', 'Performance', 5);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Static Asset Minification', 'Performance', 2);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Dependency Update', 'Maintenance', 3);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Security Dependency Audit', 'Security', 6);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'License Compliance Check', 'Legal', 4);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Terms of Service Update', 'Legal', 3);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'GDPR Compliance Audit', 'Legal', 8);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'User Privacy Policy Ref', 'Legal', 5);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Cookie Banner Logic', 'Frontend', 3);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Tracking Opt-out Fix', 'Frontend', 4);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Server Hardware Refresh', 'Infrastructure', 7);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Data Center Migration', 'Infrastructure', 10);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Backup Restore Test', 'Ops', 6);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'DR Site Setup', 'Ops', 9);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Failover Strategy', 'Infrastructure', 8);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Load Balancer Config', 'Infrastructure', 5);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Firewall Rule Updates', 'Security', 4);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Vulnerability Scanning', 'Security', 6);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Penetration Testing', 'Security', 9);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Internal Training Dev', 'Management', 3);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Hiring Planning', 'Management', 2);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Budgeting Review', 'Finance', 4);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Quarterly Roadmap', 'Management', 5);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Stakeholder Presentation', 'Management', 4);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Design System Audit', 'Design', 6);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Figma Component Cleanup', 'Design', 5);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'UI Component Library', 'Frontend', 8);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Accessibility Standard', 'Frontend', 7);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Browser Compatibility', 'Frontend', 6);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Mobile View Fixes', 'Frontend', 5);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Performance Baseline', 'Performance', 4);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Slow Query Review', 'Performance', 6);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Index Management', 'Performance', 5);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Cache Strategy', 'Performance', 7);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Session Store Optimization', 'Performance', 6);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Batch Process Tuning', 'Performance', 8);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Resource Utilization Audit', 'Ops', 5);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Cost Optimization', 'Management', 7);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Energy Efficiency Review', 'Ops', 4);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Project Alpha Shutdown', 'Management', 1);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Post-Mortem Analysis', 'Management', 3);
INSERT INTO project_tasks (project_id, task_name, task_type, difficulty_score) VALUES (1, 'Retrospective', 'Management', 2);