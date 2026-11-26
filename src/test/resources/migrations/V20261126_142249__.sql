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
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    bio TEXT,
    location TEXT,
    avatar_url TEXT,
    preferences_theme TEXT DEFAULT 'light',
    preferences_notifications BOOLEAN DEFAULT TRUE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT DEFAULT 'planning'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role TEXT NOT NULL DEFAULT 'member',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO user_profiles (user_id, bio, location) VALUES (1, 'System Administrator', 'Central Server Room');
INSERT INTO projects (owner_id, project_name, description, budget) VALUES (1, 'Legacy Migration', 'Migrating data from old to new structures', 50000.00);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Analyze schema', 10);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Cleanup redundant tables', 9);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Setup permissions', 8);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Implement logging', 7);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Performance tuning', 6);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Security audit', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Documentation update', 4);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Backup validation', 3);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'User group sync', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Final deployment', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Verify integrity', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Post-migration cleanup', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Monitoring startup', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Alert configuration', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Database optimization', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Index rebuild', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Statistics update', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Storage check', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Cache warmup', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Log rotation setup', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'API key rotation', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'SSL certification update', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Internal testing', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'External testing', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'UAT sign-off', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Release note drafting', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Deployment script audit', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Rollback plan validation', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Environment variable validation', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Config verification', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Network firewall rules update', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Load balancer config update', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Database connection pooling check', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Latency testing', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Throughput benchmarking', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Failure simulation', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Disaster recovery drill', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Final cleanup script review', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Release readiness meeting', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Deployment start', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Deployment completion', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Smoke test', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'QA verification', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Client notification', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Ticket closure', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Project archiving', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Retrospective meeting', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Lessons learned summary', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Final report publishing', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Celebration event', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Next project planning', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Budget report', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Audit log archiving', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'User access review', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Security patch review', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Performance report generation', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Compliance check', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Data retention policy enforcement', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Offboarding temporary users', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Database vacuum full', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Re-verify constraints', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Cleanup orphan records', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Update documentation portal', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Update training material', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Review service level agreements', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Optimize query plans', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Review monitoring dashboards', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Verify backup integrity', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Final system check', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Project closure signature', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Handover to operations', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Support transition', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Team appreciation', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Shutdown development environment', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Export project logs', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Final repository audit', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Codebase cleanup', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Remove unused dependencies', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Verify license compliance', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Conduct stress test', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Verify data archival', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Final review of release plan', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Confirm budget completion', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Final status update', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Final stakeholder briefing', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Archive project assets', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Deactivate guest accounts', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Cleanup temporary staging tables', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Update system capacity plan', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Final audit report delivery', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Update incident response plan', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Patch management policy review', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Review access logs', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Verify encryption settings', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Ensure audit trails active', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Final validation of requirements', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Customer sign-off', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Project formal closure', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Clean up desktop files', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Final task verification', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'System audit complete', 1)