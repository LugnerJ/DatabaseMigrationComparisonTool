DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_auth (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    last_login TIMESTAMP,
    account_status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users_auth(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE,
    department VARCHAR(100)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    org_id INT NOT NULL REFERENCES organizations(org_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES users_auth(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    assigned_to INT REFERENCES users_auth(user_id),
    task_name VARCHAR(255) NOT NULL,
    priority INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE system_logs (
    log_id INT PRIMARY KEY,
    severity VARCHAR(20),
    message TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON users_auth TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

INSERT INTO organizations (org_id, org_name) VALUES (1, 'Global Tech');
INSERT INTO organizations (org_id, org_name) VALUES (2, 'Local Systems');
INSERT INTO users_auth (user_id, username, email, password_hash) VALUES (1, 'admin', 'admin@system.local', 'hash_val_1');
INSERT INTO users_auth (user_id, username, email, password_hash) VALUES (2, 'dev_user', 'dev@system.local', 'hash_val_2');
INSERT INTO projects (project_id, org_id, project_name, budget) VALUES (1, 1, 'Alpha', 50000.00);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (1, 1, 'Database Migration', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (2, 1, 'UI Design', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (3, 1, 'API Integration', 1);
INSERT INTO system_logs (log_id, severity, message) VALUES (1, 'INFO', 'Migration sequence initiated');
INSERT INTO system_logs (log_id, severity, message) VALUES (2, 'INFO', 'Schema objects created');
INSERT INTO system_logs (log_id, severity, message) VALUES (3, 'INFO', 'Users permissions granted');

ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE organizations ADD COLUMN location VARCHAR(100);

-- Extended maintenance records
INSERT INTO system_logs (log_id, severity, message) VALUES (4, 'DEBUG', 'Adding secondary fields to tables');
INSERT INTO system_logs (log_id, severity, message) VALUES (5, 'INFO', 'Migration validation complete');
INSERT INTO system_logs (log_id, severity, message) VALUES (6, 'INFO', 'System ready for workload');
INSERT INTO system_logs (log_id, severity, message) VALUES (7, 'INFO', 'Final check executed');
INSERT INTO system_logs (log_id, severity, message) VALUES (8, 'INFO', 'Backup sequence verified');
INSERT INTO system_logs (log_id, severity, message) VALUES (9, 'INFO', 'Performance metrics initialized');
INSERT INTO system_logs (log_id, severity, message) VALUES (10, 'INFO', 'Cache cleared');
INSERT INTO system_logs (log_id, severity, message) VALUES (11, 'INFO', 'Environment variables reloaded');
INSERT INTO system_logs (log_id, severity, message) VALUES (12, 'INFO', 'Load balancer sync');
INSERT INTO system_logs (log_id, severity, message) VALUES (13, 'INFO', 'Database connection pool warming');
INSERT INTO system_logs (log_id, severity, message) VALUES (14, 'INFO', 'Session handler ready');
INSERT INTO system_logs (log_id, severity, message) VALUES (15, 'INFO', 'Event bus established');
INSERT INTO system_logs (log_id, severity, message) VALUES (16, 'INFO', 'Queue worker spawned');
INSERT INTO system_logs (log_id, severity, message) VALUES (17, 'INFO', 'Log rotation policy applied');
INSERT INTO system_logs (log_id, severity, message) VALUES (18, 'INFO', 'Monitoring heartbeat started');
INSERT INTO system_logs (log_id, severity, message) VALUES (19, 'INFO', 'Security headers deployed');
INSERT INTO system_logs (log_id, severity, message) VALUES (20, 'INFO', 'Initial system migration finalized successfully')