DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    user_role VARCHAR(50) DEFAULT 'viewer',
    department VARCHAR(100),
    employee_code VARCHAR(20)
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    bio TEXT,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    birth_date DATE,
    profile_image_url VARCHAR(500),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planning',
    owner_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (owner_id) REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    joined_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(50),
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    progress_percentage INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);
INSERT INTO users (username, email, user_role, department) VALUES ('admin', 'admin@corp.com', 'admin', 'IT');
INSERT INTO users (username, email, user_role, department) VALUES ('dev1', 'dev1@corp.com', 'editor', 'DEV');
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
ALTER TABLE users ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN IF NOT EXISTS time_zone VARCHAR(50);
ALTER TABLE users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS password_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependencies VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_notes TEXT;
INSERT INTO projects (project_name, status, budget) VALUES ('Migration Project', 'active', 50000.00);
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Setup Database', 1, 'in-progress');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Schema Design', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Permission Audit', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'User Roles Config', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Performance Tuning', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Index Optimization', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Backup Implementation', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Logging Setup', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Monitoring Integration', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Security Hardening', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'SSL Configuration', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Connection Pooling', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Storage Migration', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'API Documentation', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Unit Testing', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Integration Testing', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'User Acceptance Test', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Deployment Scripting', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'CI/CD Pipeline', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Rollback Strategy', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Final Data Sync', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Go-Live Readiness', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Post-Launch Review', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Knowledge Transfer', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Cleanup Old Data', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Archive Logs', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Decommission Legacy', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Final Sign-off', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Documentation Update', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Reporting Setup', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Cache Configuration', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Session Management', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Security Headers', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Input Validation', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'SQL Injection Prevention', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'XSS Protection', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Rate Limiting', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Throttling Config', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Request Tracing', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Correlation IDs', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Error Handling', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Retry Logic', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Timeout Settings', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Health Checks', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Metric Collection', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Dashboard Creation', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Alert Rules', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Notification Channels', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Incident Response', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Capacity Planning', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Scaling Policies', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Resource Limits', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Load Balancing', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'DNS Management', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'VPN Configuration', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Firewall Rules', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Internal Audit', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Regulatory Review', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Compliance Check', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Governance Policy', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Data Lifecycle', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Retention Rules', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Disaster Recovery', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Recovery Testing', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'System Auditing', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Database Sharding', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Partitioning Strategy', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Indexing Strategy', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Query Profiling', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Slow Log Analysis', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Deadlock Debugging', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Connection Management', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Memory Allocation', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Buffer Settings', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Transaction Isolation', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Concurrency Testing', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Bulk Load Optimization', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Vacuum Management', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Autovacuum Config', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Table Bloat Analysis', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Temp File Monitoring', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'WAL Configuration', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Replication Setup', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Failover Testing', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Standby Sync', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Log Archiving', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'PITR Verification', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Snapshot Scheduling', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Object Storage Sync', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Encryption at Rest', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Key Management', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Access Auditing', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Privilege Analysis', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Role Hierarchy', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Schema Hardening', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Hidden Tables', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Audit Log Rotation', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Alerting Thresholds', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Developer Access', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Read-Only Replicas', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Network Isolation', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'VPC Peering', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Firewall Port Config', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Proxy Implementation', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Caching Strategy', 3, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Session TTL', 1, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Data Consistency Check', 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Conflict Resolution', 3, 'todo');