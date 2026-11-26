DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    profile_picture_url VARCHAR(512),
    phone_number VARCHAR(20),
    department VARCHAR(100),
    hire_date DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(12, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    tags VARCHAR(255),
    client_name VARCHAR(255),
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    can_edit BOOLEAN DEFAULT FALSE,
    is_admin BOOLEAN DEFAULT FALSE,
    notes TEXT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_type VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN rejection_reason TEXT;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_user;
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@company.com', 'System Administrator');
INSERT INTO projects (name, description, status) VALUES ('Initial Project', 'Standard migration project', 'active');
INSERT INTO project_tasks (title, description, is_completed) VALUES ('DB Init', 'Setup initial schema', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('User Auth', 'Implement security layer', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('API Gateway', 'Setup main controller', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Logging', 'Setup centralized logging', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Cache', 'Redis integration', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Queue', 'Message queue setup', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Webhooks', 'Async event handling', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Testing', 'Unit test coverage', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('CI/CD', 'Pipeline configuration', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Monitoring', 'Health check endpoints', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Documentation', 'Swagger UI', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Security', 'Audit logging', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Refactoring', 'Optimize core modules', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Deployment', 'Kubernetes manifest', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Maintenance', 'Backup schedule', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('UI/UX', 'Dashboard styling', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Accessibility', 'WCAG compliance', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Internationalization', 'Localization setup', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Performance', 'Latency profiling', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Scalability', 'Database sharding', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Compliance', 'GDPR audit', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Analytics', 'Event tracking', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Search', 'Full text engine', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Validation', 'Schema definitions', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Notification', 'Email templates', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Storage', 'S3 buckets', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Security', 'Token rotation', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Optimization', 'Query tuning', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Cleanup', 'Stale data purge', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Infrastructure', 'Load balancer', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Support', 'Helpdesk integration', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Partners', 'API handshake', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Feedback', 'User survey form', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Integrity', 'Foreign key checks', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Backup', 'Restore testing', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Redundancy', 'Multi-AZ setup', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Versioning', 'API semver', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Migration', 'Data import', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Optimization', 'Indexing', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Audit', 'Security logs', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Deployment', 'Release strategy', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Testing', 'Integration tests', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Maintenance', 'Patching cycle', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Security', 'Role based access', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Architecture', 'Review design docs', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Cleanup', 'Remove unused deps', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Refactoring', 'Clean up legacy code', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Stability', 'Concurrency testing', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Frontend', 'Responsive design', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Backend', 'Business logic', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Security', 'CORS policies', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('UX', 'User onboarding', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Analytics', 'User segmentation', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Support', 'KB articles', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Performance', 'Asset optimization', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Security', 'Encryption at rest', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Infrastructure', 'Environment variables', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Compliance', 'Accessibility audit', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Communication', 'Chat notifications', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Data', 'Data migration script', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('UI', 'Theme support', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Backend', 'Rate limiting', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Security', 'WAF configuration', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Infrastructure', 'Container health', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Testing', 'Load testing', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Support', 'Ticket triage', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Frontend', 'Code splitting', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Documentation', 'Developer manual', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Security', 'Input sanitization', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Maintenance', 'Dependency updates', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('UX', 'Performance feedback', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Architecture', 'Microservices split', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Backend', 'JWT validation', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Infrastructure', 'DNS management', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Testing', 'Regression suite', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Compliance', 'Data retention policy', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Analytics', 'Conversion tracking', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Frontend', 'State management', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Backend', 'ORM mapping', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Security', 'Cross-site scripting mitigation', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Infrastructure', 'Git repository setup', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Support', 'Issue templates', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('UI', 'Logo and assets', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Backend', 'Background jobs', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Security', 'Password hashing', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Infrastructure', 'Server hardening', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Testing', 'Smoke tests', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Maintenance', 'Cleanup scripts', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('UX', 'Workflow optimization', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Architecture', 'Data flow design', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Frontend', 'Component library', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Backend', 'Data validation logic', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Security', 'Request signing', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Infrastructure', 'VPC configuration', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Support', 'Bug reporting flow', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('UI', 'Dark mode support', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Backend', 'Concurrency handling', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Security', 'Token invalidation', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Infrastructure', 'VPN tunnel setup', FALSE);
INSERT INTO project_tasks (title, description, is_completed) VALUES ('Finalization', 'Project handover', FALSE);