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
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    priority INT,
    due_date TIMESTAMP,
    estimated_hours INT
);
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO projects (name, description, budget) VALUES ('Migration Project', 'Complex database migration', 5000.00);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Refactor Schema', 'In Progress', 1);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Update Permissions', 'Pending', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Run Tests', 'Pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Backup', 'Pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Deploy', 'Pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Cleanup', 'Pending', 6);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Documentation', 'Pending', 7);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Audit', 'Pending', 8);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Verify', 'Pending', 9);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Finalize', 'Pending', 10);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Close', 'Pending', 11);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Review', 'Pending', 12);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Analyze', 'Pending', 13);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Check', 'Pending', 14);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Optimize', 'Pending', 15);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Index', 'Pending', 16);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Vacuum', 'Pending', 17);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Analyze Table', 'Pending', 18);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Grant Access', 'Pending', 19);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Revoke Old', 'Pending', 20);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Enable Triggers', 'Pending', 21);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Disable Constraints', 'Pending', 22);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Fix Sequences', 'Pending', 23);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Sync IDs', 'Pending', 24);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Rebuild Indexes', 'Pending', 25);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Clear Temp', 'Pending', 26);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Truncate Logs', 'Pending', 27);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Rotate Keys', 'Pending', 28);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Validate Data', 'Pending', 29);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Cleanup Temp', 'Pending', 30);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Finalize Migration', 'Pending', 31);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Send Report', 'Pending', 32);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Archive', 'Pending', 33);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Update Metadata', 'Pending', 34);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Cleanup Redundant', 'Pending', 35);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Analyze Performance', 'Pending', 36);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Recompute Stats', 'Pending', 37);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Refine', 'Pending', 38);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Polish', 'Pending', 39);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Polish', 'Pending', 40);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Commit Changes', 'Pending', 41);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Tag Release', 'Pending', 42);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Notify Stakeholders', 'Pending', 43);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'End Project', 'Pending', 44);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Post Mortem', 'Pending', 45);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Review Code', 'Pending', 46);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Update Docs', 'Pending', 47);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Review', 'Pending', 48);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Project Closure', 'Pending', 49);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'System Shutdown', 'Pending', 50);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Maintenance Mode', 'Pending', 51);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Exit', 'Pending', 52);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Shutdown DB', 'Pending', 53);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Sync', 'Pending', 54);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Audit', 'Pending', 55);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Cleanup Final', 'Pending', 56);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Ready', 'Pending', 57);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'DeployProd', 'Pending', 58);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'EnableAccess', 'Pending', 59);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'CheckConnectivity', 'Pending', 60);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'SmokeTest', 'Pending', 61);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'FullSuite', 'Pending', 62);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'VerifyIntegrity', 'Pending', 63);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'CheckBackups', 'Pending', 64);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'MonitorLoad', 'Pending', 65);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'OptimizeQuery', 'Pending', 66);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'CheckLogs', 'Pending', 67);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'CleanupOld', 'Pending', 68);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'UpdateStats', 'Pending', 69);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'SecureData', 'Pending', 70);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'HashPasswords', 'Pending', 71);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'SaltPasswords', 'Pending', 72);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'EnableSSL', 'Pending', 73);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'UpdateCerts', 'Pending', 74);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'FinalCheck', 'Pending', 75);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'ValidateConfig', 'Pending', 76);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'PatchSystem', 'Pending', 77);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'VerifyDeployment', 'Pending', 78);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'CleanupResources', 'Pending', 79);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'ReleaseResources', 'Pending', 80);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'SubmitMigration', 'Pending', 81);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'SignOff', 'Pending', 82);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Closure', 'Pending', 83);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'ArchiveHistory', 'Pending', 84);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'FinalCleanup', 'Pending', 85);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'SystemExit', 'Pending', 86);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Finish', 'Pending', 87);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Stop', 'Pending', 88);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'End', 'Pending', 89);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Complete', 'Pending', 90);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Done', 'Pending', 91);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Success', 'Pending', 92);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Approved', 'Pending', 93);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Published', 'Pending', 94);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Distributed', 'Pending', 95);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Indexed', 'Pending', 96);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Optimized', 'Pending', 97);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Validated', 'Pending', 98);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Verified', 'Pending', 99);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Committed', 'Pending', 100);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Released', 'Pending', 101);