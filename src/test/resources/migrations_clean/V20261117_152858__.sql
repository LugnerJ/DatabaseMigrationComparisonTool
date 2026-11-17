DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(50),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 0
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    dependency_task_id INTEGER
);
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
INSERT INTO users (username, email, account_level) VALUES ('admin_sys', 'admin@internal.corp', 10);
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'System', 'Administrator', 'Primary system maintainer account');
INSERT INTO projects (owner_id, project_name, description, budget) VALUES (1, 'Migration Alpha', 'Initial database setup', 50000.00);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Setup Schema', 'Configure primary tables', 40);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Assign Roles', 'Set up granular permissions', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Testing', 'Run unit tests on DB', 20);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Security Audit', 'Review password policies', 30);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Backups', 'Configure pg_dump schedules', 15);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Monitoring', 'Implement log rotation', 25);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Integration', 'Sync with external API', 50);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Documentation', 'Write API specs', 20);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Refactoring', 'Optimize core functions', 40);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Deployment', 'Automate pipeline', 60);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'User Training', 'Prepare manuals', 15);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Performance Tuning', 'Adjust indexing', 35);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Patching', 'Update minor dependencies', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Compliance', 'GDPR review', 25);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Scalability', 'Partition large tables', 45);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Latency Tests', 'Benchmark query speed', 20);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Encryption', 'Review SSL certs', 30);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Data Cleanup', 'Archive old records', 20);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Logging', 'Enable audit triggers', 25);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Cleanup', 'Remove staging data', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Verify Permissions', 'Re-check grant levels', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Final Review', 'Release approval', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Go Live', 'Switch DNS records', 2);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Post-mortem', 'Discuss outcomes', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Close Account', 'Disable admin account', 1);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Clean up keys', 'Delete temp access', 2);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Update docs', 'Mark project done', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Email team', 'Notify completion', 1);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Finalize reports', 'Export metrics', 8);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Archive', 'Compress tablespaces', 12);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Support handoff', 'Document support path', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Cleanup logs', 'Delete debug files', 3);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Final status report', 'Stakeholder presentation', 4);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Shutdown dev nodes', 'Provision resources', 2);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Verify checksums', 'Check DB integrity', 6);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'System cleanup', 'Vacuum analyze', 4);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Final check', 'Final sanity pass', 2);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Task completion status', 'Report generation', 2);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Final sign off', 'CEO review', 1)