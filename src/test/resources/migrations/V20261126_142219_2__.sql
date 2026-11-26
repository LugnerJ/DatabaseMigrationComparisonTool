DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_admin;
DROP USER IF EXISTS bob_dev;
CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(12, 2) DEFAULT 0.00,
    biography TEXT,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER,
    status VARCHAR(50) DEFAULT 'draft'
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    comments TEXT
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER alice_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO alice_admin;
GRANT developer_role TO bob_dev;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN temporary_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
INSERT INTO users_profiles (username, email, biography) VALUES ('admin_user', 'admin@corp.local', 'System Administrator');
INSERT INTO projects (id, title, description, budget, status) VALUES (1, 'Migration Project', 'Database migration task', 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Setup DB', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Test Data', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Validation', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Deploy', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Cleanup', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Backup', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Documentation', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Handover', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Optimization', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Security Audit', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Scaling', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Monitoring', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Indexing', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Refactoring', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Logging', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Caching', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Queueing', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Parsing', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Encoding', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Compression', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Encryption', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Hashing', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Serialization', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Deserialization', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Benchmarking', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Debugging', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Analysis', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Planning', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Estimation', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Scheduling', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Reporting', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Alerting', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Auditing', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Provisioning', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Integration', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Verification', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Transition', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Support', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Maintenance', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Training', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Review', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Feedback', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Closure', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Finalization', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Approval', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Validation_Step_2', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Quality_Gate', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Compliance_Check', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Performance_Check', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Security_Scan', FALSE)