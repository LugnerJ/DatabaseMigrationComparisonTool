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
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    bio TEXT,
    location TEXT,
    avatar_url TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role TEXT DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'pending',
    deadline TIMESTAMP WITH TIME ZONE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO projects (project_name, description, owner_id, budget) VALUES ('Main Project', 'Central System', 1, 50000.00);
INSERT INTO user_profiles (user_id, bio, location) VALUES (1, 'System Administrator', 'New York');
INSERT INTO user_profiles (user_id, bio, location) VALUES (2, 'Lead Developer', 'San Francisco');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'admin');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'manager');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Setup Database', 5, 'in-progress');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Review Requirements', 4, 'completed');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Write documentation', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Security audit', 5, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Deploy to staging', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Cleanup logs', 1, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Refactor auth module', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Configure backups', 5, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Prepare release', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Update libraries', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Optimize queries', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Test endpoint latency', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Fix header CSS', 1, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Verify encryption', 5, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Check memory leaks', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Update documentation', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Clean temp files', 1, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Review pull requests', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Add validation rules', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Audit user roles', 5, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Sync user data', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Monitor error logs', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Update API specs', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Scale worker nodes', 5, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Improve cache strategy', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Check database consistency', 5, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Refactor UI components', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Fix minor bugs', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Finalize user interface', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Perform load testing', 5, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Optimize image assets', 1, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Update environment configs', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Resolve linting errors', 1, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Validate form inputs', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Setup monitoring alerts', 5, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Archiving old data', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Update translation files', 1, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Sync production env', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Update user permissions', 5, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Improve search speed', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Fix responsive layout', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Export data to csv', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Check SSL certificates', 5, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Analyze session logs', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Upgrade web server', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Cleanup temporary storage', 1, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Review architecture', 5, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Test mobile view', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Update node dependencies', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Enhance error handling', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Verify user emails', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Format code structure', 1, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Add unit tests', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Update deployment scripts', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Fix broken links', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Configure load balancer', 5, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Monitor disk space', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Standardize logging', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Review API rate limits', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Update project README', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Implement dark mode', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Audit security logs', 5, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Fix input accessibility', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Update service workers', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Refresh CDN cache', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Verify data integrity', 5, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Debug session persistence', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Optimize fonts', 1, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Run accessibility audit', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Update build version', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Sync development branch', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Implement auto-save', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Refactor style guide', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Cleanup orphan tables', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Enhance logging metadata', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Update privacy policy', 5, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Check memory limits', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Fix animation timing', 1, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Validate file uploads', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Manage email templates', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Increase test coverage', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Backup configuration', 5, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Optimize static assets', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Reset demo database', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Fix navigation menu', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Apply patches', 5, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Setup logging pipeline', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Final polish', 3, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Prepare release notes', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Check system clock', 2, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Verify build pipeline', 5, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Confirm deployments', 4, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Submit project report', 3, 'pending');