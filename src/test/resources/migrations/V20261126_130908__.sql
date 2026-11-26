DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    profile_data TEXT,
    department VARCHAR(100),
    role VARCHAR(50),
    preferences TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    tags TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    complexity_score INTEGER,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_in_project VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER
);
CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    user_id INTEGER,
    table_name VARCHAR(100),
    operation VARCHAR(20),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45),
    user_agent TEXT,
    session_id VARCHAR(255),
    request_id VARCHAR(255)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_user;
INSERT INTO users (user_id, username, email, role) VALUES (1, 'admin', 'admin@corp.com', 'superuser');
INSERT INTO projects (project_id, name, owner_id) VALUES (101, 'Migration Project', 1);
INSERT INTO tasks (task_id, project_id, title) VALUES (1001, 101, 'Cleanup Old Data');
INSERT INTO tasks (task_id, project_id, title) VALUES (1002, 101, 'Initialize Schema');
INSERT INTO tasks (task_id, project_id, title) VALUES (1003, 101, 'Verify Permissions');
INSERT INTO tasks (task_id, project_id, title) VALUES (1004, 101, 'Setup Audit Logging');
INSERT INTO tasks (task_id, project_id, title) VALUES (1005, 101, 'Optimize Indexing');
INSERT INTO tasks (task_id, project_id, title) VALUES (1006, 101, 'Load Initial Users');
INSERT INTO tasks (task_id, project_id, title) VALUES (1007, 101, 'Configure Security');
INSERT INTO tasks (task_id, project_id, title) VALUES (1008, 101, 'Enable Triggers');
INSERT INTO tasks (task_id, project_id, title) VALUES (1009, 101, 'Perform Smoke Test');
INSERT INTO tasks (task_id, project_id, title) VALUES (1010, 101, 'Finalize Migration');
INSERT INTO tasks (task_id, project_id, title) VALUES (1011, 101, 'Generate Report');
INSERT INTO tasks (task_id, project_id, title) VALUES (1012, 101, 'Archive Logs');
INSERT INTO tasks (task_id, project_id, title) VALUES (1013, 101, 'Review Code');
INSERT INTO tasks (task_id, project_id, title) VALUES (1014, 101, 'Deploy to Prod');
INSERT INTO tasks (task_id, project_id, title) VALUES (1015, 101, 'Notify Stakeholders');
INSERT INTO tasks (task_id, project_id, title) VALUES (1016, 101, 'Start Services');
INSERT INTO tasks (task_id, project_id, title) VALUES (1017, 101, 'Monitor Performance');
INSERT INTO tasks (task_id, project_id, title) VALUES (1018, 101, 'Backup Database');
INSERT INTO tasks (task_id, project_id, title) VALUES (1019, 101, 'Clear Caches');
INSERT INTO tasks (task_id, project_id, title) VALUES (1020, 101, 'Final Cleanup');
INSERT INTO tasks (task_id, project_id, title) VALUES (1021, 101, 'Validate Constraints');
INSERT INTO tasks (task_id, project_id, title) VALUES (1022, 101, 'Update Metadata');
INSERT INTO tasks (task_id, project_id, title) VALUES (1023, 101, 'Refresh Statistics');
INSERT INTO tasks (task_id, project_id, title) VALUES (1024, 101, 'Verify Sequences');
INSERT INTO tasks (task_id, project_id, title) VALUES (1025, 101, 'Set Defaults');
INSERT INTO tasks (task_id, project_id, title) VALUES (1026, 101, 'Apply Patches');
INSERT INTO tasks (task_id, project_id, title) VALUES (1027, 101, 'Synchronize Time');
INSERT INTO tasks (task_id, project_id, title) VALUES (1028, 101, 'Enable Caching');
INSERT INTO tasks (task_id, project_id, title) VALUES (1029, 101, 'Validate Configs');
INSERT INTO tasks (task_id, project_id, title) VALUES (1030, 101, 'Cleanup Workspace');
INSERT INTO tasks (task_id, project_id, title) VALUES (1031, 101, 'Close Tickets');
INSERT INTO tasks (task_id, project_id, title) VALUES (1032, 101, 'Release Version');
INSERT INTO tasks (task_id, project_id, title) VALUES (1033, 101, 'Final Signoff');
INSERT INTO tasks (task_id, project_id, title) VALUES (1034, 101, 'System Shutdown');
INSERT INTO tasks (task_id, project_id, title) VALUES (1035, 101, 'System Reboot');
INSERT INTO tasks (task_id, project_id, title) VALUES (1036, 101, 'Verify Connectivity');
INSERT INTO tasks (task_id, project_id, title) VALUES (1037, 101, 'Update Documentation');
INSERT INTO tasks (task_id, project_id, title) VALUES (1038, 101, 'Close Project');
INSERT INTO tasks (task_id, project_id, title) VALUES (1039, 101, 'Final Archival');
INSERT INTO tasks (task_id, project_id, title) VALUES (1040, 101, 'Shutdown Servers');
INSERT INTO tasks (task_id, project_id, title) VALUES (1041, 101, 'Cleanup Temp Files');
INSERT INTO tasks (task_id, project_id, title) VALUES (1042, 101, 'Check disk space');
INSERT INTO tasks (task_id, project_id, title) VALUES (1043, 101, 'Rebuild indexes');
INSERT INTO tasks (task_id, project_id, title) VALUES (1044, 101, 'Vacuum tables');
INSERT INTO tasks (task_id, project_id, title) VALUES (1045, 101, 'Analyze tables');
INSERT INTO tasks (task_id, project_id, title) VALUES (1046, 101, 'Rotate Logs');
INSERT INTO tasks (task_id, project_id, title) VALUES (1047, 101, 'Check permissions');
INSERT INTO tasks (task_id, project_id, title) VALUES (1048, 101, 'Test backups');
INSERT INTO tasks (task_id, project_id, title) VALUES (1049, 101, 'Audit access');
INSERT INTO tasks (task_id, project_id, title) VALUES (1050, 101, 'Done');
ALTER TABLE users ADD COLUMN age INTEGER;
ALTER TABLE users ADD COLUMN phone VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN version INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN secret_key VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN effort_level INTEGER;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(20)