DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status TEXT DEFAULT 'pending',
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    location TEXT,
    avatar_url TEXT,
    preferred_language TEXT DEFAULT 'en',
    timezone TEXT DEFAULT 'UTC',
    FOREIGN KEY (user_id) REFERENCES users (user_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    title TEXT NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    deadline TIMESTAMP WITH TIME ZONE,
    priority INTEGER DEFAULT 1,
    budget NUMERIC(15, 2),
    is_archived BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (owner_id) REFERENCES users (user_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role TEXT DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects (project_id),
    FOREIGN KEY (user_id) REFERENCES users (user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    title TEXT NOT NULL,
    status TEXT DEFAULT 'todo',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    tags TEXT[],
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE,
    FOREIGN KEY (project_id) REFERENCES projects (project_id),
    FOREIGN KEY (assigned_to) REFERENCES users (user_id)
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
INSERT INTO projects (owner_id, title, description) VALUES (1, 'Initial Project', 'Migration Setup');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Security Review', 'in-progress');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Database Optimization', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Performance Monitoring', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Audit Logging', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Backup Strategy', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Data Consistency Check', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'API Documentation', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Frontend Refactoring', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Unit Testing', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Integration Testing', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Load Testing', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Deployment Automation', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Environment Cleanup', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Cloud Scaling', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Cost Analysis', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Security Patching', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'User Role Mapping', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Access Control Review', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Data Archival', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Index Maintenance', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Query Profiling', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Transaction Isolation', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Connection Pooling', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Cache Strategy', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Redis Integration', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Kubernetes Setup', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Helm Charts', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'CI Pipeline', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'CD Pipeline', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Log Aggregation', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Error Monitoring', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Metrics Collection', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Alert Configuration', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Notification System', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Email Templates', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'OAuth Implementation', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'JWT Handling', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Token Rotation', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Password Hashing', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'MFA Implementation', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Rate Limiting', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Input Validation', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'SQL Injection Prevention', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'XSS Prevention', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'CORS Configuration', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'SSL/TLS Configuration', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Session Management', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Storage Optimization', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Object Storage', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'CDN Setup', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Load Balancer', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Auto Scaling', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Instance Selection', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Resource Limits', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Health Checks', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Graceful Shutdown', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Blue-Green Deployment', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Canary Release', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Rollback Strategy', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Statefulsets', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Persistence Volumes', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Config Maps', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secrets Management', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Ingress Controller', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Service Mesh', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Sidecar Pattern', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Distributed Tracing', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Circuit Breaker', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'API Gateway', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'GraphQL Schema', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'REST API Design', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Event Driven Architecture', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Message Queue', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Kafka Setup', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Consumer Groups', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Dead Letter Queue', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Idempotency', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Distributed Transactions', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Saga Pattern', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Event Sourcing', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'CQRS', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'DDD', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Testing Pyramid', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Mocking Strategy', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Code Coverage', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Static Analysis', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Dependency Scanning', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Compliance Check', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Data Privacy', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'GDPR Compliance', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Audit Logs', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Reporting Engine', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Dashboard UI', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'User Feedback Loop', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'A/B Testing', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Feature Flags', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Documentation Site', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Knowledge Base', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Final Release', 'todo')