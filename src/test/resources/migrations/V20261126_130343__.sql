DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_roles;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS service_app;
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE users_roles (
    user_id INTEGER REFERENCES system_users(user_id),
    role_id INTEGER REFERENCES roles(role_id),
    PRIMARY KEY (user_id, role_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    due_date DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_description VARCHAR(255)
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON system_users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;
INSERT INTO system_users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO roles (role_name) VALUES ('manager');
INSERT INTO roles (role_name) VALUES ('developer');
INSERT INTO roles (role_name) VALUES ('tester');
INSERT INTO projects (project_name, status) VALUES ('Migration Project', 'IN_PROGRESS');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Initial Schema Design');
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Define core tables', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Establish security constraints', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Implement user management', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Configure application roles', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Verify data integrity rules', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Test primary keys', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Test foreign keys', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Optimize indexing strategy', 4);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Prepare documentation', 5);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Draft backup procedures', 5);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Review storage requirements', 4);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Setup monitoring hooks', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Define audit trail', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Set up cleanup scripts', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Validate constraint naming', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Cross reference entity maps', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Sync deployment scripts', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Update config values', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Refresh test environment', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Conduct stress testing', 4);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Ensure SQL compliance', 5);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Finalize release note', 5);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Archive old schemas', 5);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Update firewall rules', 4);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Audit user accounts', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Revoke excessive rights', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Encrypt sensitive columns', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Implement logging', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Setup failover', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Review connection pools', 4);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Optimize query plans', 5);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Analyze table bloat', 5);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Clean up temp tables', 4);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Validate primary keys', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Verify unique constraints', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Check indexing efficiency', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Align column naming', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Check data types', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Consolidate migrations', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Verify sequence parity', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Check trigger state', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Monitor disk latency', 4);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Configure autovacuum', 5);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Adjust memory settings', 5);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Scale worker threads', 4);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Check lock contention', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Examine deadlock logs', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Refine transaction logic', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Document deployment steps', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Validate backup restore', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Run smoke tests', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Execute unit tests', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Verify integration tests', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Perform security scans', 4);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Evaluate performance', 5);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Submit for QA review', 5);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Obtain stakeholder signoff', 4);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Deploy to staging', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Verify staging connectivity', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Run staging migrations', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Check migration logs', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Prepare production plan', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Schedule maintenance window', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Notify relevant teams', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Verify pre-flight checks', 4);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Execute production plan', 5);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Verify post-migration state', 5);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Monitor application logs', 4);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Check database health', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Perform rollback check', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Clear temporary storage', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Finalize project report', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Close open issues', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Archive project assets', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Update wiki documentation', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Remove temporary users', 4);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Decommission dev nodes', 5);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Finalize post-mortem', 5);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Distribute lessons learned', 4);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Clean up workspace', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Verify clean exit', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Confirm shutdown', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Final sync commit', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Tag git release', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Merge feature branches', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Rebuild index stats', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Update stats collection', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Optimize data layout', 4);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Recheck disk space', 5);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Clear stale connections', 5);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Check for orphan rows', 4);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Verify data normalization', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Confirm integrity tests', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Finalize migration phase', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority) VALUES (1, 'Cleanup complete', 1);
ALTER TABLE system_users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE roles ADD COLUMN description TEXT;
ALTER TABLE users_roles ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_milestones ADD COLUMN cost_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE system_users ADD COLUMN password_hash TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE roles ADD COLUMN system_role BOOLEAN DEFAULT FALSE;
ALTER TABLE users_roles ADD COLUMN created_by_user INTEGER;
ALTER TABLE project_milestones ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;