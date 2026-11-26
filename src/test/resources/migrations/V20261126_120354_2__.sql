DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    preferences_theme VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES user_profiles(user_id)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assigned VARCHAR(50),
    joined_date DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(255),
    priority_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50)
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    module_name VARCHAR(100),
    user_performed_action INTEGER
);
INSERT INTO user_profiles (user_id, username, email, first_name, last_name, account_level) VALUES (1, 'admin_user', 'admin@example.com', 'System', 'Admin', 9);
INSERT INTO projects (project_id, project_name, budget, status, owner_id) VALUES (101, 'Alpha Migration', 50000.00, 'In-Progress', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority_score) VALUES (1, 101, 1, 'Database Initialization', 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority_score) VALUES (2, 101, 1, 'User Role Mapping', 8);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority_score) VALUES (3, 101, 1, 'Data Consistency Check', 9);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority_score) VALUES (4, 101, 1, 'Performance Tuning', 7);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority_score) VALUES (5, 101, 1, 'Network Configuration', 6);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority_score) VALUES (6, 101, 1, 'Backup Verification', 10);
INSERT INTO system_logs (log_level, message, module_name) VALUES ('INFO', 'Migration Table Initialization', 'SetupModule');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('INFO', 'User Creation Complete', 'SecurityModule');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('INFO', 'Permission Assignment Initiated', 'SecurityModule');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('INFO', 'Index Generation Start', 'StorageModule');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('INFO', 'Index Generation Complete', 'StorageModule');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('INFO', 'Cleanup Completed', 'MaintenanceModule');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE system_logs ADD COLUMN process_id INTEGER DEFAULT 0;
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Post-Alter operations completed', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Validation of schemas', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Final synchronization signal', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Heartbeat signal', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Ready for incoming connections', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Memory threshold checked', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Cache cleared', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Buffer pool flushed', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Socket initialized', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'SSL Handshake successful', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Worker pool started', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Logging service online', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Auth service linked', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'API gateway connected', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Storage engine connected', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Notification service active', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Audit stream initialized', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Telemetry stream initialized', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Compression module loaded', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Encryption module loaded', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Scheduler service loaded', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Event loop active', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Interrupt handler registered', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Configuration loaded', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Environment verified', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Nodes synced', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Replica status healthy', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Load balancer polled', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Connection timeout set', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Query timeout set', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Write consistency level high', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Read consistency level low', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Query optimizer refreshed', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Table stats updated', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Index usage reviewed', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Temp tablespace allocated', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Bloat reduction initiated', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Worker threads throttled', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'IO bandwidth restricted', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Backup scheduled', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Archive mode confirmed', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Replication lag monitored', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Deadlocks identified', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Blocked processes killed', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Session timeout active', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Transaction isolation set', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Persistence engine confirmed', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Transaction integrity verified', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Rollback path defined', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Commit strategy validated', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Log rotation started', 'SystemCore');
INSERT INTO system_logs (log_level, message, module_name) VALUES ('DEBUG', 'Migration successful', 'Finalizer');