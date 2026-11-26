DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    internal_ref_code INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER,
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title VARCHAR(500),
    description TEXT,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_category VARCHAR(100),
    is_milestone BOOLEAN
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO users (username, email, internal_ref_code) VALUES ('admin_user', 'admin@example.com', 1001);
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Migration Project', 1, 50000.00, 'ACTIVE');
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Setup DB', 'Initialize schema structure', 20);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'User Auth', 'Implement security', 40);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'API Layer', 'REST endpoints', 60);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'UI Layer', 'Frontend dashboard', 80);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Testing', 'QA cycle', 30);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Docs', 'Technical manuals', 10);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Security Audit', 'Pen test', 25);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Load Testing', 'Scalability', 15);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Deployment', 'CI/CD pipeline', 10);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Refactoring', 'Code cleanup', 40);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Data Migration', 'Legacy import', 50);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Logging', 'Centralized logs', 5);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Caching', 'Redis integration', 15);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Validation', 'Schema constraints', 10);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Backup Strategy', 'DR plan', 20);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Notification Service', 'Email alerts', 12);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'OAuth2 setup', 'SSO auth', 30);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Role Management', 'RBAC system', 25);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Audit Logs', 'Compliance', 15);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Monitoring', 'Prometheus', 20);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Env Config', 'Secrets mgmt', 5);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Dependency Update', 'Version bumps', 10);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Static Analysis', 'Linting', 5);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Browser Support', 'CSS testing', 20);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Mobile Responsive', 'Media queries', 30);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Accessibility', 'W3C compliance', 40);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Localize', 'i18n implementation', 50);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'SEO', 'Meta tags', 10);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Analytics', 'Tag Manager', 15);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Webhook', 'Third-party integration', 25);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Batch Job', 'Cleanup task', 10);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Error Tracking', 'Sentry setup', 5);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Compression', 'Asset optimization', 10);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'CDN Config', 'Edge caching', 5);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Healthcheck', 'Endpoint status', 2);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Rate Limiting', 'API throttling', 15);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'DB Indexes', 'Query optimization', 20);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Connection Pool', 'PgBouncer', 10);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Cleanup Scripts', 'Daily pruning', 5);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'File Storage', 'S3 buckets', 25);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Search Index', 'Elasticsearch', 40);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'WebSocket', 'Real-time updates', 50);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'GraphQL', 'Schema definitions', 60);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Unit Test Coverage', 'TDD practice', 100);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Integration Test', 'Scenario testing', 80);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'User Stories', 'Backlog grooming', 20);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Retrospective', 'Sprint review', 5);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Final Release', 'Prod push', 10);
INSERT INTO project_tasks (project_id, task_title, description, estimated_hours) VALUES (1, 'Post-mortem', 'Lessons learned', 5);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20)