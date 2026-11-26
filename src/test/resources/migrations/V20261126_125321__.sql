DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS application_viewer;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES app_users(user_id),
    bio TEXT,
    profile_picture_url TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    created_by INTEGER REFERENCES app_users(user_id),
    deadline TIMESTAMP WITH TIME ZONE,
    status TEXT DEFAULT 'open'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    task_title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    progress_percentage INTEGER DEFAULT 0,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO application_viewer;

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO app_users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO projects (project_name, description, created_by) VALUES ('Database Migration', 'Migrating legacy schema', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Define Schema', 2, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Setup Users', 1, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Test Migration', 2, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Cleanup', 1, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Finalize', 2, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Backup', 1, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Verify Data', 2, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Logging', 1, 1);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Security Audit', 2, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Documentation', 1, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Patching', 2, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Performance Tuning', 1, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Index Creation', 2, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Constraint Review', 1, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Trigger Update', 2, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Stored Proc', 1, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'View Optimization', 2, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Cache Flush', 1, 1);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Log Rotation', 2, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Disk Cleanup', 1, 1);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Node Check', 2, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Stats Update', 1, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Health Check', 2, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Refactor', 1, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Unit Tests', 2, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Integration Tests', 1, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Deploy Stage', 2, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Deploy Prod', 1, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'User Training', 2, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Support Setup', 1, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'KPI Tracking', 2, 1);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Report Generation', 1, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Email Alerts', 2, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Webhook Config', 1, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'API Documentation', 2, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'SDK Update', 1, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Security Patch', 2, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'UI Update', 1, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Theme Swap', 2, 1);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Accessibility Fix', 1, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'SEO Setup', 2, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Analytics Integration', 1, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Consent Banner', 2, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Cookie Policy', 1, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Privacy Policy', 2, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Terms of Service', 1, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Final Polish', 2, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'QA Review', 1, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Hotfix', 2, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Rollback Plan', 1, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Emergency Protocol', 2, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Failover Test', 1, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Replication Check', 2, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Latency Test', 1, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Throughput Check', 2, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Load Test', 1, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Stress Test', 2, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Scalability Review', 1, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Architecture Review', 2, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Dependency Update', 1, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Code Linting', 2, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Formatting', 1, 1);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Comments', 2, 1);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Dead Code Removal', 1, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Optimization', 2, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Caching Strategy', 1, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Query Profiling', 2, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Connection Pooling', 1, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Sharding Strategy', 2, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Backup Strategy', 1, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Restore Test', 2, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Integrity Check', 1, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Encryption At Rest', 2, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Encryption In Transit', 1, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Key Rotation', 2, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'IAM Role Setup', 1, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Cloud Policy', 2, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Auto Scaling', 1, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Serverless Config', 2, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Load Balancer', 1, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'CDN Setup', 2, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'WAF Config', 1, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'DNS Management', 2, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Certificate renewal', 1, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'SSH Access', 2, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'VPN Setup', 1, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Firewall Rules', 2, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Port Security', 1, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Traffic Audit', 2, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Log Aggregation', 1, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Metric Collection', 2, 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Dashboard Creation', 1, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Alert Rules', 2, 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'On Call Setup', 1, 2);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Post-mortem', 2, 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Knowledge Base', 1, 2);