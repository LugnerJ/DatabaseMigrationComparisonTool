DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    user_metadata TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'pending',
    priority INTEGER DEFAULT 1,
    tags TEXT[],
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT DEFAULT 'contributor',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    task_description TEXT,
    priority INTEGER DEFAULT 0,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    status TEXT DEFAULT 'open',
    due_date TIMESTAMP,
    is_milestone BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Alpha Project', 'Initial infrastructure development', 50000.00);
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Setup DB schema', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Configure Networking', 'in-progress');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Security Review', 'open');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Deployment', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Documentation', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Load Testing', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Bug Triage', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'User Training', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Final Release', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Post-Launch Support', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Review Meetings', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Performance Tuning', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Backup Strategy', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Compliance Check', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'External Audit', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Cloud Scaling', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'API Gateway setup', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'CDN Integration', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Auth Service', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Cache Layer', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Monitoring Setup', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Logging Pipeline', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'CI/CD Pipeline', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Docker Migration', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Kubernetes Cluster', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secret Management', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Data Migration', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Legacy Cleanup', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Frontend Refactor', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'State Management', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Responsive Design', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Accessibility Check', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'SEO Optimization', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'I18N Implementation', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'L10N Strings', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Component Library', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Storybook Setup', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Unit Testing', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Integration Tests', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'End-to-End Tests', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Performance Tests', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Security Scanning', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Static Analysis', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Code Review Flow', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Documentation Site', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Technical Debt Review', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Dependency Update', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'NodeJS Upgrade', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'TypeScript Migration', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'GraphQL Schema', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Resolver Implementation', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'DataLoader Setup', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Subscription Support', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Database Indexing', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Query Profiling', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Connection Pool Tuning', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Read Replicas', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Write Strategy', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Failure Recovery', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Disaster Recovery', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Data Retention', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'GDPR Compliance', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Privacy Policy', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Terms of Service', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Cookie Banner', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Analytics Integration', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Error Tracking', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Performance Monitoring', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Alerting Rules', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Dashboard Configuration', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Incident Response', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'On-call Schedule', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Knowledge Base', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Internal Wiki', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Architecture Diagram', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Infrastructure Map', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Vulnerability Patching', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Penetration Testing', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Red Teaming', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'SOC2 Preparation', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'ISO Certification', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Marketing Pages', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Landing Page', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Email Campaigns', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Newsletter Setup', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Customer Onboarding', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Support Ticketing', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Community Forum', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Feature Requests', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Roadmap Publication', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Changelog Management', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Version Release', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Hotfix Procedure', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Rollback Plan', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Database Snapshot', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Clean Up', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Final Review', 'pending');
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;