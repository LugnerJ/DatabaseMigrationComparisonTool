DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    profile_bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title TEXT NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    category TEXT,
    importance_level TEXT
);
GRANT SELECT, INSERT, UPDATE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO application_user;
INSERT INTO users (username, email, profile_bio) VALUES ('admin_user', 'admin@example.com', 'System administrator account');
INSERT INTO projects (owner_id, project_name, description, budget, status) VALUES (1, 'Alpha Project', 'Initial development phase', 50000.00, 'active');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Database Setup', 'Initialize PostgreSQL schemas', 8.5);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Migration Scripting', 'Create initial DDL scripts', 12.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Security Setup', 'Configure roles and permissions', 4.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Backups', 'Configure archive logging', 6.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Performance Tuning', 'Index optimization', 10.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Documentation', 'Technical design docs', 5.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'QA Testing', 'Regression suite', 15.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Deployment', 'Production rollout', 2.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Monitoring', 'Set up alerts', 3.5);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'API Design', 'Define endpoints', 20.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Integration', 'Third-party auth', 8.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Bug Fixing', 'Initial issues', 10.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Refactoring', 'Clean code review', 12.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Configuration', 'Environment vars', 1.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Analytics', 'Event tracking', 7.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Security Patch', 'Fix vulnerability', 3.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'User Feedback', 'UI Adjustments', 4.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Localization', 'Translation support', 9.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Caching', 'Redis integration', 6.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Load Balancing', 'Proxy configuration', 5.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Health Checks', 'Service status', 2.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Data Export', 'CSV reports', 4.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Dependency Update', 'Package audit', 3.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Cleanup', 'Temp storage purge', 1.5);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'CI/CD Pipeline', 'GitHub Actions', 11.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Logging', 'Log aggregation', 4.5);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Secrets Management', 'Vault integration', 7.5);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Scaling', 'Auto-scaling policy', 6.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Optimization', 'Query plan review', 9.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Validation', 'Schema enforcement', 2.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Migration Test', 'Dry run check', 4.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Final Build', 'Release packaging', 1.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Post-Launch Audit', 'Review metrics', 5.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Data Migration', 'Sync source to target', 14.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'User Auth Audit', 'Security check', 3.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Training', 'Onboarding materials', 8.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Bug Triage', 'Sort priority', 2.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Team Sync', 'Weekly planning', 1.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Architecture Review', 'Pattern alignment', 4.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Code Review', 'Peer feedback', 6.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Environment Setup', 'Docker local dev', 3.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Client Demo', 'Feature showcase', 2.5);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Bug Fix: Auth', 'Token expiry logic', 3.5);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Bug Fix: UI', 'Alignment issues', 2.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Performance Fix', 'Query optimization', 5.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Security Hardening', 'CSP headers', 3.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Final Review', 'Release readiness', 4.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, task_description, estimated_hours) VALUES (1, 1, 'Archive', 'Old logs', 0.5)