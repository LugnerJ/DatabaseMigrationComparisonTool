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
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    bio TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    preferences JSON
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'draft',
    priority INTEGER DEFAULT 0
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours REAL,
    difficulty_score INTEGER
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_details TEXT,
    actor_name VARCHAR(100),
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    severity_level INTEGER
);
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
GRANT SELECT ON user_profiles TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON project_members TO app_viewer;
GRANT SELECT ON project_tasks TO app_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_logs TO app_manager;
INSERT INTO user_profiles (username, email, bio, account_level) VALUES ('admin_user', 'admin@sys.local', 'Primary system administrator', 10);
INSERT INTO projects (title, description, owner_id, budget, status) VALUES ('Initial Deployment', 'First phase migration', 1, 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Setup DB', 'Initialize schema structure', 8.5);
INSERT INTO system_logs (event_type, event_details, severity_level) VALUES ('MIGRATION_EXEC', 'Successfully initialized base tables and user roles', 1);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Define Access', 'Assign permissions to roles', 2.0);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Cleanup', 'Drop legacy objects', 1.5);
INSERT INTO system_logs (event_type, event_details, severity_level) VALUES ('INFO', 'Batch insert complete', 0);
INSERT INTO system_logs (event_type, event_details, severity_level) VALUES ('DEBUG', 'Verification complete', 0);
INSERT INTO system_logs (event_type, event_details, severity_level) VALUES ('WARN', 'No further actions pending', 0);
INSERT INTO system_logs (event_type, event_details, severity_level) VALUES ('AUDIT', 'Final state reached', 1);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Finalize', 'Closure of migration ticket', 0.5);
INSERT INTO user_profiles (username, email, bio) VALUES ('support_rep', 'support@sys.local', 'Help desk operator');
INSERT INTO projects (title, description, status) VALUES ('Security Audit', 'Reviewing permission hierarchies', 'planned');
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (2, 'Review Roles', 'Verify GRANT statements', 5.0);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (2, 'Verify Passwords', 'Check credential strength', 3.0);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (2, 'Documentation', 'Update internal system docs', 4.0);
INSERT INTO system_logs (event_type, event_details, severity_level) VALUES ('MAINTENANCE', 'Running cleanup routines', 2);
INSERT INTO user_profiles (username, email, bio) VALUES ('developer_one', 'dev1@sys.local', 'Backend engineer');
INSERT INTO user_profiles (username, email, bio) VALUES ('developer_two', 'dev2@sys.local', 'Frontend engineer');
INSERT INTO projects (title, description, status) VALUES ('UI Refresh', 'Frontend migration project', 'active');
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (3, 'Refactor Components', 'Migrate to modern patterns', 12.0);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (3, 'CSS Cleanup', 'Optimize stylesheet usage', 6.0);
INSERT INTO system_logs (event_type, event_details, severity_level) VALUES ('PROCESS', 'Table modification verified', 1);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (3, 'E2E Testing', 'Running full suit of UI tests', 10.0);
INSERT INTO system_logs (event_type, event_details, severity_level) VALUES ('BOOTSTRAP', 'System migration sequence finalized', 0);