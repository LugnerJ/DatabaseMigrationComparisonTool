DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user_v1;
CREATE USER application_user_v1 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    preferences_settings TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    deadline DATE,
    status VARCHAR(50) DEFAULT 'draft'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'member',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    task_details TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    due_date DATE
);
GRANT SELECT, INSERT, UPDATE ON users TO application_user_v1;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_user_v1;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user_v1;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user_v1;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user_v1;
INSERT INTO users (username, email, account_balance) VALUES ('admin_sys', 'admin@sys.local', 0.00);
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'System', 'Admin', 'Root system account');
INSERT INTO projects (owner_id, project_name, description, budget) VALUES (1, 'Initial Migration Project', 'Setup of the system base tables and user roles', 5000.00);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Database initialization', 'Create schema and grant permissions', 1);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Security hardening', 'Configure row-level policies and user roles', 2);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Data seeding', 'Populate initial configuration entities', 3);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Validation', 'Verify table integrity and constraints', 4);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Backup setup', 'Establish automated dump procedures', 5);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Log rotation', 'Configure external storage for audit logs', 6);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'API Documentation', 'Expose endpoints for management', 7);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Frontend integration', 'Sync UI with the new tables', 8);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'User testing', 'Perform UAT with stakeholders', 9);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Final deployment', 'Promote to staging environment', 10);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Performance tuning', 'Optimize query indexes for large data', 11);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Security audit', 'Check for SQL injection vulnerabilities', 12);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Network isolation', 'Configure firewall access for users', 13);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Storage cleanup', 'Clear temporary migration files', 14);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Documentation updates', 'Update internal Wiki and Readme', 15);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Monitoring set up', 'Enable Prometheus metrics collection', 16);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Alerting rules', 'Set thresholds for system alerts', 17);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Access review', 'Audit all created user permissions', 18);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Cleanup redundant tables', 'Drop staging tables created during dev', 19);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Final status update', 'Mark migration as completed', 20);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Create maintenance scripts', 'Create utility for data cleanup', 21);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Write recovery guide', 'Detail steps for disaster recovery', 22);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Update configuration files', 'Set environment variables correctly', 23);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Optimize primary keys', 'Verify indexing strategies', 24);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Implement soft deletes', 'Add deleted_at column helper', 25);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Test foreign keys', 'Validate cascading behaviors', 26);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Scale resources', 'Check database server load capacity', 27);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Cleanup logs', 'Purge migration history logs', 28);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Archive process', 'Establish data archiving strategy', 29);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Review constraints', 'Check unique and check constraints', 30);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Optimize joins', 'Verify query execution plans', 31);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Update schema metadata', 'Ensure version numbering is accurate', 32);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Sync timezones', 'Align all servers to UTC', 33);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Verify disk space', 'Check partition utilization', 34);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Set up read replicas', 'Configure load balancing', 35);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Create read-only user', 'Grant restricted access', 36);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Audit user activity', 'Check pg_stat_activity', 37);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Configure caching', 'Set up redis or similar caching layer', 38);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Test concurrent access', 'Simulate heavy load scenarios', 39);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Cleanup temporary tables', 'Remove leftover migration workspace', 40);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Refresh statistics', 'Analyze all table metrics', 41);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Final sanity check', 'Run regression test suite', 42);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Lock tables', 'Prevent unauthorized modifications', 43);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Verify checksums', 'Ensure no data corruption occurred', 44);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Enable transaction logs', 'Ensure WAL is active', 45);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Review permissions', 'Verify current access control list', 46);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Prepare release notes', 'Document changes for the team', 47);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Deployment completion', 'Sign off on database migration', 48);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Post-migration monitoring', 'Watch for anomalies', 49);
INSERT INTO project_tasks (project_id, title, task_details, priority) VALUES (1, 'Close project', 'Set project status to finished', 50);