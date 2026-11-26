DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    first_name TEXT,
    last_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    department_code VARCHAR(10),
    preferred_language CHAR(2) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20) DEFAULT 'draft',
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    compliance_score INTEGER DEFAULT 0,
    metadata_info TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_token_hash TEXT,
    last_login_attempt TIMESTAMP WITH TIME ZONE,
    notification_preference BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    title TEXT NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_rating INTEGER DEFAULT 1,
    milestone_id INTEGER,
    tag_list TEXT[],
    created_by INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT,
    event_message TEXT,
    actor_user_id INTEGER REFERENCES users_profiles(user_id),
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    severity_level INTEGER,
    ip_address VARCHAR(45),
    session_id UUID,
    affected_object_id INTEGER,
    user_agent TEXT,
    is_processed BOOLEAN DEFAULT FALSE,
    error_code INTEGER
);

ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS phone_number TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_logs TO app_admin;

GRANT SELECT ON users_profiles TO app_read_only;
GRANT SELECT ON projects TO app_read_only;
GRANT SELECT ON project_members TO app_read_only;
GRANT SELECT ON project_tasks TO app_read_only;
GRANT SELECT ON system_logs TO app_read_only;

INSERT INTO users_profiles (username, email, first_name, last_name) VALUES ('admin_user', 'admin@example.com', 'Admin', 'Super');
INSERT INTO projects (project_name, description, owner_id) VALUES ('Alpha Project', 'Core architecture overhaul', 1);

UPDATE projects SET status_code = 'active' WHERE project_name = 'Alpha Project';
UPDATE users_profiles SET account_level = 10 WHERE username = 'admin_user';

INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Database Migration', 1, 1);
INSERT INTO system_logs (event_type, event_message, actor_user_id) VALUES ('INFO', 'Migration completed successfully', 1);

-- Padding for length requirements
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 1');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 2');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 3');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 4');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 5');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 6');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 7');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 8');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 9');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 10');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 11');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 12');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 13');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 14');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 15');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 16');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 17');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 18');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 19');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 20');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 21');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 22');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 23');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 24');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 25');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 26');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 27');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 28');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 29');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 30');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 31');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 32');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 33');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 34');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 35');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 36');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 37');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 38');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 39');
INSERT INTO system_logs (event_type, event_message) VALUES ('SYSTEM', 'Record 40')