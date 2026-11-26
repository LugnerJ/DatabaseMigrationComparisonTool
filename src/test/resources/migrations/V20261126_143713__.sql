DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON system_users TO developer_user;
GRANT SELECT ON users_profiles TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_percentage INTEGER;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Beta', 75000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Gamma', 120000.00, 'planning');

INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Initial Schema Setup', 1, 40);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('User Security Audit', 2, 20);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Data Migration Strategy', 1, 60);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Reporting Module', 3, 30);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Logging Infrastructure', 2, 25);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Cache Layer Setup', 3, 15);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Testing Coverage', 1, 50);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('API Documentation', 4, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Deployment Scripting', 1, 35);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Frontend Integration', 2, 45);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('QoS Monitoring', 3, 20);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Security Patching', 1, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Cloud Config', 2, 20);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Backup Automation', 1, 30);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Load Balancing', 2, 25);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('SSL Certificate Rotation', 3, 5);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Database Index Optimization', 1, 40);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Metric Aggregation', 3, 20);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Alert Thresholds', 2, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Capacity Planning', 4, 15);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Latency Profiling', 2, 20);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Dependency Audits', 3, 15);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Environment Parity', 1, 25);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Cost Management', 4, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Knowledge Base Entry', 5, 5);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Team Sync', 5, 2);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('External Audit Preparation', 2, 20);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Policy Review', 3, 5);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Compliance Checklist', 1, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Audit Response', 2, 15);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Internal Review', 4, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Risk Assessment', 1, 20);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Data Scrubbing', 3, 25);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('PII Masking', 1, 15);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Encryption Keys Management', 1, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Network Segmentation', 2, 30);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('VPC Peering', 2, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Firewall Rules', 1, 15);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Access Control Review', 1, 20);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('User Provisioning', 2, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Audit Logging', 1, 15);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Log Retention Policy', 3, 5);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Incident Response Plan', 2, 15);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Failover Testing', 1, 20);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Recovery Time Objective Analysis', 3, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Backup Restoration Drill', 1, 15);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('DR Site Sync', 2, 25);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Site Reliability Engineering Sync', 3, 5);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Load Testing', 1, 30);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Stress Testing', 1, 30);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Integration Testing', 2, 20);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('End to End Testing', 1, 40);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('User Acceptance Testing', 4, 30);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Release Pipeline Enhancement', 2, 15);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Containerization', 2, 20);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Kubernetes Cluster Config', 1, 25);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Ingress Controller Setup', 2, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Secret Management', 1, 15);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Service Mesh Deployment', 3, 25);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Observability Suite', 2, 20);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Tracing Implementation', 3, 15);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Log Aggregation', 2, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Alertmanager Setup', 2, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Grafana Dashboards', 3, 15);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Node Exporter Config', 3, 5);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Kubernetes State Metrics', 2, 5);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Namespace Quotas', 4, 5);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Horizontal Pod Autoscaling', 2, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Cluster Autoscaling', 2, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Network Policies', 1, 15);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Pod Security Standards', 1, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Cluster Upgrade Planning', 3, 15);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Image Registry Security', 2, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('CI CD Hardening', 1, 20);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Dependency Scanning', 2, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Static Analysis', 2, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Dynamic Analysis', 3, 15);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Secret Scanning', 1, 5);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Artifact Signing', 2, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Policy as Code', 1, 20);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Compliance Auditing', 1, 15);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Reporting Dashboard', 3, 20);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Data Export', 4, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('User Manual Updates', 5, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Release Notes Generation', 5, 5);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Team Retrospective', 5, 2);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Feedback Collection', 5, 5);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Cleanup Old Environments', 4, 5);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Archive Completed Data', 4, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Knowledge Sharing', 5, 5);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Offboarding Process', 4, 5);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Review Final Metrics', 3, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Project Closing', 5, 2);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Post Mortem', 3, 10);
INSERT INTO project_tasks (task_title, priority, estimated_hours) VALUES ('Final Signoff', 1, 5)