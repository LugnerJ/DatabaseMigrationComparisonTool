DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    preferences_theme VARCHAR(50) DEFAULT 'dark',
    failed_login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    registration_ip VARCHAR(45)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    priority_rank INTEGER DEFAULT 0,
    is_public BOOLEAN DEFAULT FALSE,
    archived BOOLEAN DEFAULT FALSE,
    department_code VARCHAR(10)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_system(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    can_edit BOOLEAN DEFAULT TRUE,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_system(id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    task_category VARCHAR(100),
    status_code VARCHAR(20) DEFAULT 'todo',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users_system TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
INSERT INTO users_system (username, email, account_level) VALUES ('admin_user', 'admin@corp.com', 99);
INSERT INTO projects (name, description, budget, status) VALUES ('Migration Alpha', 'Database architecture overhaul', 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Initial Schema Setup', 'in_progress');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Permission Review', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Cleanup Old Tables', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'User Mapping Verification', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Security Audit', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Index Optimization', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Logging Configuration', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Backup Strategy', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Connection Pooling', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Query Performance Test', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Integration Tests', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Documentation Draft', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Release Preparation', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Validation Loop', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Cleanup Temp Files', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Final Commit', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Wait for Approval', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Verify Foreign Keys', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Sequence Reset', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Cache Invalidation', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Network Topology Check', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Firewall Rules Update', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Encryption Key Rotation', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'SSL Certificate Refresh', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Log Rotation Config', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Timezone Sync', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Local Storage Audit', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Disk Quota Check', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Memory Allocation Update', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'CPU Pinning Strategy', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Read Replica Setup', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Write Master Sync', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Load Balancer Update', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Session Timeout Update', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Token Expiry Sync', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Cors Policy Update', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Csp Header Implementation', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Api Versioning', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Schema Migration Log', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Deadlock Detection Enable', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Explain Plan Analysis', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Vacuum Strategy', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Autovacuum Tuning', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Buffer Pool Tuning', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Checkpoint Frequency', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Wal Log Level Change', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Hot Standby Sync', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Streaming Replication', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Synchronous Commit', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Logical Decoding', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Transaction Isolation', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Savepoint Support', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Two Phase Commit', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Partial Indexing', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Expression Indexing', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Bloom Filter Usage', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Brin Index Setup', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Gist Index Setup', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Gin Index Setup', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Hash Index Setup', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Table Partitioning', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Hash Partitioning', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Range Partitioning', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'List Partitioning', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Sub Partitioning', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Parallel Worker Config', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Cost Model Tuning', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Statistics Target', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Random Page Cost', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Seq Page Cost', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Effective Cache Size', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Shared Buffer Size', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Temp Buffer Size', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Work Mem', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Maintenance Work Mem', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Max Connections', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Superuser Reserve Conns', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Tcp Keepalives', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Client Encoding', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Date Style', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Interval Style', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'LC Collate', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'LC Ctype', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'LC Numeric', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'LC Time', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Default Transaction IS', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Role Inheritance', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Row Level Security', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Policy Creation', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Audit Log Schema', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Log Triggers', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Extension Loading', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'PlpgSQL Functions', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Trigger Procedures', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Custom Types', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Enum Definitions', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Composite Types', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Range Types', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Domain Types', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Sequence Ownership', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Identity Columns', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Default Values', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'NotNull Constraints', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Unique Constraints', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'ForeignKey Integrity', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Index Creation', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Table Analysis', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Statistics Collection', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Post Deployment Verification', 'pending');