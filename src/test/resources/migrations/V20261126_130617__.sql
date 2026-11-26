DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_service_user;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    preferred_language VARCHAR(10),
    timezone VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES app_users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES app_users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    priority INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_service_user;

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@system.local');
INSERT INTO projects (owner_id, project_name, status) VALUES (1, 'Initial Migration Project', 'active');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Cleanup database', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Define schema structure', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Implement user authentication', 'in_progress');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Set up logging', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Add performance indices', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Configure caching', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Security audit', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Deployment pipeline', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Integration tests', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'User documentation', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'API documentation', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Feedback loop implementation', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Database optimization', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Load balancing configuration', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'SSL certification', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Email notification service', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Report generation module', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'UI/UX redesign', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Mobile compatibility', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Multi-tenant structure', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Data archival strategy', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Log rotation setup', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Health checks', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Monitoring dashboard', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Backup verification', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Disaster recovery plan', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Compliance check', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Third-party integrations', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Internationalization', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Accessibility improvements', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Performance benchmarking', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Cost analysis', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Maintenance mode feature', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Version control policy', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Code style guidelines', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Automated linting', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Unit test coverage', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'End-to-end tests', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Release management', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Hotfix workflow', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Analytics integration', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Data scrubbing', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Input validation', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Output encoding', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Session management', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Token rotation', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Encryption at rest', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'TLS configuration', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Password hashing', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Rate limiting', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Bot protection', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Audit logging', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Error tracking', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Alerting rules', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Capacity planning', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Traffic shaping', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Content delivery network', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Caching strategy', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Query optimization', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Index maintenance', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Partitioning', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Vertical scaling', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Horizontal scaling', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Database replication', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Failover testing', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Schema migration tool', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Seed data management', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Sandbox environment', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Staging environment', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Production checklist', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Post-mortem review', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Knowledge base', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Team training', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'External partner access', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'License management', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Contract review', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Legal requirements', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Privacy policy update', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Terms of service update', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Cookies policy', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Regulatory compliance', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Internal controls', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'External audit prep', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Risk assessment', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Asset management', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Change management', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Incident response', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Business continuity', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Disaster recovery', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Data retention policy', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Encryption key management', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Access control review', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Password policy', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Multi-factor authentication', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Single sign-on', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'User lifecycle management', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Audit trail', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Final system handshake', 'pending');