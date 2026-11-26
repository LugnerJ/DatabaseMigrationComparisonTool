DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    full_name VARCHAR(255),
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_code VARCHAR(10),
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_manager BOOLEAN DEFAULT FALSE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 0,
    complexity_score FLOAT8,
    estimated_hours FLOAT8,
    actual_hours FLOAT8,
    task_status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_modified TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_members_member_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO service_app;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@sys.local', 'System Admin');
INSERT INTO projects (project_name, status, budget) VALUES ('Migration Alpha', 'Active', 5000.00);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Schema Validation', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Mapping', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Permission Sync', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Consistency', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cleanup Old Tables', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Backup Indices', 6);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Verify Constraints', 7);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Finalize Migration', 8);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Logging Check', 9);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Audit Trail', 10);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Notification Service', 11);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Email Worker', 12);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cache Invalidation', 13);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Warm Up Cache', 14);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Health Check', 15);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Monitoring Setup', 16);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Alert Configuration', 17);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Load Balancer Update', 18);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'SSL Renewal', 19);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Documentation Sync', 20);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Security Review', 21);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Penetration Test', 22);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Deployment Script', 23);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Rollback Strategy', 24);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Post-deployment Smoke', 25);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Client Notification', 26);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'API Documentation', 27);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'UI Sync', 28);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'UX Review', 29);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'CSS Purge', 30);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Bundle Optimization', 31);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'CDN Propagation', 32);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Log Rotation', 33);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Disk Cleanup', 34);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Vacuum', 35);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Statistics Update', 36);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Dependency Update', 37);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Unit Test Suite', 38);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Integration Tests', 39);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'End-to-end Test', 40);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Stress Testing', 41);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Performance Baseline', 42);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Capacity Planning', 43);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Disaster Recovery', 44);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Redundancy', 45);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Archive Old Data', 46);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Anonymization', 47);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'PII Removal', 48);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'GDPR Compliance', 49);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Consent Log', 50);