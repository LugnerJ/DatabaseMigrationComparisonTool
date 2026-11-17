DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    bio TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_code VARCHAR(20),
    priority_level INTEGER DEFAULT 1,
    tags VARCHAR(255)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    contribution_score INTEGER DEFAULT 0
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity_level VARCHAR(20)
);
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_admin;
GRANT SELECT ON users_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
INSERT INTO users_profiles (username, email, bio) VALUES ('admin_user', 'admin@internal.com', 'Main system administrator');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Migration', 50000.00, 'in-progress');
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Initial schema definition', 20);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Index optimization', 15);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Permission audit', 10);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Final data cleanup', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Report generation', 8);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'API documentation', 12);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Load testing', 40);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Security hardening', 25);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Network configuration', 10);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Compliance review', 15);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Backup synchronization', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Logging setup', 8);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Monitoring configuration', 12);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Alert integration', 7);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'User training', 20);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Documentation review', 10);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Performance tuning', 30);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Capacity planning', 10);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Disaster recovery test', 20);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Client signoff', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Post-migration cleanup', 10);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Archiving old logs', 4);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Scaling verification', 15);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Final deployment', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Post-deployment monitoring', 40);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Support handover', 20);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Bug triage', 15);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Security scan', 10);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Compliance report', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Data integrity check', 15);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Storage cleanup', 8);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Cache optimization', 10);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Queue monitoring', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Error analysis', 12);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Metric dashboarding', 10);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Traffic analysis', 15);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Request tracing', 20);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Latency reduction', 25);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Throughput scaling', 20);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'External integration', 30);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Database migration testing', 20);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Application refactoring', 50);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Schema migration script', 15);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Data transformation', 40);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Legacy system retirement', 20);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Project closure', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Retrospective meeting', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Final status report', 4);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Team appreciation', 1);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Project assets storage', 2);
UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE users_profiles SET is_active = TRUE WHERE username = 'admin_user';
DELETE FROM project_tasks WHERE estimated_hours < 1;