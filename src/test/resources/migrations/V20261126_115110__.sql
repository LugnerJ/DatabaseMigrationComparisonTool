DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(12, 2) DEFAULT 0.00,
    last_login TIMESTAMP,
    profile_data TEXT,
    department_code CHAR(5)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT,
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permissions TEXT[]
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(200),
    details TEXT,
    difficulty_score INTEGER DEFAULT 0,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours REAL,
    actual_hours REAL,
    category VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
INSERT INTO users (username, email, department_code) VALUES ('admin_user', 'admin@corp.com', 'MGMT');
INSERT INTO projects (project_name, owner_id, budget) VALUES ('Migration Alpha', 1, 50000.00);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Schema Design', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'User Setup', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Permissions', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Data Import', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Performance Tuning', 8);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Audit Logs', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Backup Strategy', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Documentation', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Testing Phase', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Production Deployment', 7);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Security Review', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Final Cleanup', 1);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'API Integration', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'UI Components', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Validation Logic', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Error Handling', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Logging Implementation', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Monitoring Setup', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Load Testing', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Resource Allocation', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Stakeholder Briefing', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Compliance Check', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Training Material', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Feature Flag Setup', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Database Migration', 8);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Dependency Update', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Containerization', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Network Configuration', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'SSL Setup', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Load Balancer', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Auto-Scaling', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Backup Verification', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Redundancy Check', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Disaster Recovery', 7);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Metric Collection', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Dashboard Creation', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Alerting Config', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Service Discovery', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'DNS Setup', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'CDN Configuration', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Cache Strategy', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Database Indexing', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Query Optimization', 7);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Table Partitioning', 8);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Read Replicas', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Write Buffering', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Connection Pooling', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Timeout Policy', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Retry Logic', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Circuit Breaking', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Rate Limiting', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Auth Token Refresh', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Session Timeout', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'CSRF Protection', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'XSS Sanitization', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'SQL Injection Prevention', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Input Validation', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Payload Encryption', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Log Masking', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Data Anonymization', 7);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Audit Trail', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'User Activity Monitor', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Access Log Cleanup', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Storage Optimization', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Archiving Policy', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Purge Strategy', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Consistency Checks', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Integrity Constraints', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Primary Key Audit', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Foreign Key Check', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Unique Index Check', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Check Constraint Review', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Enum Cleanup', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Default Value Audit', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Schema Mapping', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Data Mapping', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'ETL Scripting', 7);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Batch Import Test', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Validation Script', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Data Cleansing', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Duplicate Removal', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Normalization Check', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'De-normalization Review', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'View Definition', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Function Migration', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Procedure Migration', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Sequences Sync', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Collation Test', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Timezone Handling', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Encoding Setup', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'User Permissions', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Role Definition', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Policy Testing', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Firewall Rules', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'VPN Setup', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Encryption at Rest', 6);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Encryption in Transit', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Key Rotation', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Secret Management', 5);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Audit Log Exporter', 4);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Final Sign-off', 2);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Handover Docs', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Support Setup', 3);
INSERT INTO project_tasks (project_id, title, difficulty_score) VALUES (1, 'Client Onboarding', 4)