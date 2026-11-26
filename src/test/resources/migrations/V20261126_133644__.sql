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
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_attempts INTEGER DEFAULT 0,
    profile_data VARCHAR(1000),
    department_code VARCHAR(50),
    manager_id INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id),
    description VARCHAR(2000),
    priority_level INTEGER DEFAULT 1,
    is_template BOOLEAN DEFAULT FALSE,
    project_type VARCHAR(100)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    description VARCHAR(4000),
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO service_app;
INSERT INTO users (username, email, profile_data) VALUES ('admin', 'admin@sys.local', 'System Administrator');
INSERT INTO projects (project_name, start_date, status) VALUES ('Initial Migration Project', '2023-01-01', 'ACTIVE');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Setup Database', 'DONE');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Define Schema', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Security Audit', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'User Permissions', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Backup Strategy', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Monitoring Setup', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Logging Implementation', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Cloud Integration', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Data Validation', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Cache Optimization', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'API Documentation', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Unit Testing', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Load Testing', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Integration Testing', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Security Hardening', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Compliance Review', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Network Configuration', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Firewall Setup', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Load Balancer', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Database Clustering', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Read Replicas', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Backup Automation', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Disaster Recovery', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Failover Testing', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Latency Optimization', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Code Review', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Pull Request Review', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Merge Branch', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Deploy to Staging', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'UAT Signoff', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Production Rollout', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Post Deployment Verification', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'System Tuning', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Log Rotation', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Disk Cleanup', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Memory Management', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'CPU Profiling', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Query Optimization', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Index Maintenance', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Statistics Update', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Connection Pooling', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Session Management', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Security Patching', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Certificate Renewal', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Secret Rotation', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Audit Trail Verification', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Data Masking', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Access Control Review', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Encryption at Rest', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Transport Encryption', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'User Training', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Knowledge Base Update', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Stakeholder Reporting', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Budget Reconciliation', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Timeline Adjustment', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Resource Allocation', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Risk Assessment', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Vendor Management', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'License Management', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Contract Review', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Service Level Agreement', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Support Desk Setup', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Incident Response Plan', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Change Control Process', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Project Closure Report', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Lessons Learned Session', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Archive Project Data', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Final Project Review', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Cleanup Temporary Files', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Delete Old Backups', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Decommission Servers', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Finalize Billing', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Update Version History', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Final Release Note', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Marketing Update', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Sales Training', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Customer Notification', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Feedback Collection', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Performance Analysis', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Reliability Check', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Security Audit Final', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Compliance Signoff', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Project Archiving', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Knowledge Transfer', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Team Debrief', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Project Survey', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Final Budget Report', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'KPI Analysis', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Strategy Refinement', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Vision Review', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Future Roadmap', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Goal Alignment', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Process Automation', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Metric Tracking', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Efficiency Improvement', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Infrastructure Scale', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Technology Upgrade', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Architecture Review', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Capacity Planning', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Vendor Selection', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Project Handover', 'PENDING');
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20) DEFAULT 'MEDIUM';