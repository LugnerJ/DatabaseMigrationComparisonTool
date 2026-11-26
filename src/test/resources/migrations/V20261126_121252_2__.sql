DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_theme VARCHAR(50) DEFAULT 'dark',
    notification_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_rank INTEGER,
    internal_code VARCHAR(50),
    is_public BOOLEAN DEFAULT FALSE,
    version_number INTEGER DEFAULT 1,
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assigned VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    access_level INTEGER DEFAULT 1,
    is_lead BOOLEAN DEFAULT FALSE,
    work_capacity_hours INTEGER DEFAULT 40,
    department_code VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    severity_level VARCHAR(20),
    is_blocked BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    category_tag VARCHAR(100),
    quality_score INTEGER DEFAULT 0,
    verification_required BOOLEAN DEFAULT TRUE,
    reviewer_id INTEGER REFERENCES user_profiles(user_id),
    notes_log TEXT
);

GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO user_profiles (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO projects (name, description, budget) VALUES ('Main System Migration', 'Database migration project', 50000.00);
INSERT INTO project_tasks (title, project_id) VALUES ('Initial Setup', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Data Cleaning', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Index Optimization', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Validation Run', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Backup Generation', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Security Audit', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Access Control Review', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Documentation', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Stress Testing', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Final Deployment', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Post-Migration Check', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Cleanup', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Logging', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Performance Tuning', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Capacity Planning', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Error Handling Refinement', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('User Training', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Compliance Check', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Feature Verification', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Rollback Strategy', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Incident Response', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Client Approval', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Final Report', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Archiving', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('License Check', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Hardware Setup', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Network Optimization', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Monitoring Setup', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Alert Configuration', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('User Account Sync', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Permission Mapping', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Role Definition', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Policy Enforcement', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Data Scrubbing', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Consistency Check', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Integrity Verification', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Storage Management', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Cache Clearing', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Session Cleanup', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Log Archiving', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Queue Purging', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Memory Optimization', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Service Restart', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Dependency Check', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Build Verification', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Quality Assurance', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Release Preparation', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Deployment Scripting', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Rollback Validation', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Smoke Testing', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Regression Testing', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('User Acceptance Testing', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Performance Baseline', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Monitoring Thresholds', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Log Aggregation', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Metric Collection', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Reporting Dashboard', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Notification System', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Mail Server Configuration', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('API Gateway Setup', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Load Balancer Setup', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('SSL Certificate Update', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Firewall Rules', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('DDoS Protection', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Intrusion Detection', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Endpoint Protection', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Patch Management', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Configuration Audit', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Audit Log Analysis', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Access Review', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Password Policy Update', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('MFA Integration', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('SSO Configuration', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Identity Provider Setup', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Data Masking', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Anonymization', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('GDPR Compliance', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Data Retention Policy', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Right to be Forgotten', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Data Breach Protocol', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Disaster Recovery Drill', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Offsite Backup', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Hot Site Setup', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('High Availability Setup', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Redundancy Check', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Failover Testing', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Load Test Execution', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Capacity Scaling', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Resource Optimization', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Code Review', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Static Analysis', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Dynamic Analysis', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Vulnerability Scan', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Penetration Test', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Security Hardening', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Key Management', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Secret Rotation', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Encryption Audit', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Compliance Reporting', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('End of Project Review', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Knowledge Transfer', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Success Metrics', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Stakeholder Meeting', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Final Presentation', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Closeout Report', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Project Decommissioning', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Maintenance Handover', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Future Roadmap', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Team Appreciation', 1);
INSERT INTO project_tasks (title, project_id) VALUES ('Project Closure', 1);