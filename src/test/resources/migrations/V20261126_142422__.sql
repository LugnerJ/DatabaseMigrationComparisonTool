DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    profile_data TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_system(id),
    title TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    meta_info TEXT
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_system(id),
    role_type TEXT NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status TEXT DEFAULT 'active'
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_user_id INTEGER REFERENCES users_system(id),
    task_name TEXT NOT NULL,
    task_detail TEXT,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP WITH TIME ZONE,
    priority_level TEXT,
    notes TEXT,
    version_num INTEGER DEFAULT 1,
    dependency_task_id INTEGER
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO users_system (username, email, profile_data) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (owner_id, title, description, budget, tags) VALUES (1, 'Alpha Project', 'Core architecture migration', 50000.00, ARRAY['IT', 'Infrastructure']);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Initial Setup', 'Initialize DB tables', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Data Migration', 'Import legacy data', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Security Audit', 'Review access controls', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Performance Tuning', 'Optimize indices', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Documentation', 'Update technical specs', 'Low');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'User Testing', 'UAT sessions', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Deployment Prep', 'Package release artifacts', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Post-Launch Monitor', 'Health check routines', 'Low');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Backup Strategy', 'Configure automated snapshots', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Cleanup', 'Purge temp tables', 'Low');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Final Approval', 'Stakeholder signoff', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Report Generation', 'Export metrics', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Logging Setup', 'Configure log rotation', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Cache Warmup', 'Populate redis cache', 'Low');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Network Config', 'Update VPC rules', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Load Balancer', 'Adjust timeout settings', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Firewall Check', 'Verify ingress rules', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Storage Sync', 'Sync assets folder', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Asset Minification', 'Compress static files', 'Low');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'CDN Propagation', 'Purge cache', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Domain Update', 'Point DNS', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'SSL Verification', 'Renew certificates', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Health Check Endpoint', 'Verify status route', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'API Documentation', 'Swagger update', 'Low');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Service Discovery', 'Register instances', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Metrics Dashboard', 'Configure Grafana', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Alert Rules', 'Define threshold alerts', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Incident Response', 'Run mock drill', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Team Training', 'Knowledge transfer', 'Low');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Bug Triage', 'Sort pending tickets', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Hotfix Release', 'Patch critical flaw', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Data Archiving', 'Cold storage migration', 'Low');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Compliance Check', 'GDPR audit', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'License Review', 'Check open source deps', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Code Review', 'Peer analysis', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Build Pipeline', 'CI optimization', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Environment Sync', 'Verify env vars', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Secret Rotation', 'Renew API keys', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'DB Snapshot', 'Trigger manual backup', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Latency Test', 'Benchmark endpoints', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Throughput Test', 'Stress test service', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Session Store', 'Configure session persistence', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Cookie Security', 'Set secure flags', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Header Security', 'Apply CSP policy', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Rate Limiting', 'Setup throttle mechanism', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Error Handling', 'Uniform error responses', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Validation Logic', 'Strict schema checks', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Unit Testing', 'Achieve 80% coverage', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Integration Testing', 'Validate service chain', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'E2E Automation', 'Setup browser tests', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Build Container', 'Dockerize app', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Registry Push', 'Publish images', 'Low');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Deploy Stage', 'Update staging env', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Deploy Prod', 'Canary release', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Rollback Drill', 'Test revert procedure', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Feature Flag', 'Enable new module', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Cleanup Old Data', 'Remove orphaned records', 'Low');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'System Reboot', 'Cycle server nodes', 'Medium');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Verification', 'Final sanity check', 'High');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_detail, priority_level) VALUES (1, 1, 'Close Project', 'Archive workspace', 'Low');
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS status TEXT DEFAULT 'draft';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS assigned_at TIMESTAMP WITH TIME ZONE;