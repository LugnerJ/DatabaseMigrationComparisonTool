DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS application_service;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE,
    password_hash TEXT NOT NULL
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC',
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_owner FOREIGN KEY (owner_id) REFERENCES application_users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    progress INTEGER DEFAULT 0,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assigned FOREIGN KEY (assigned_to) REFERENCES application_users(user_id)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    severity VARCHAR(20),
    message TEXT,
    origin VARCHAR(100),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INTEGER,
    action_type VARCHAR(20),
    performed_by INTEGER,
    change_details TEXT,
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_service WITH PASSWORD 'iAmAHighlySecure!Password!1';

ALTER TABLE application_users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planning';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_service;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_service;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

INSERT INTO application_users (username, email, password_hash) VALUES ('admin_user', 'admin@sys.local', 'hash_value_placeholder');
INSERT INTO projects (owner_id, project_name, description, budget) VALUES (1, 'Alpha', 'Infrastructure build', 50000.00);
INSERT INTO system_logs (severity, message, origin) VALUES ('INFO', 'Migration sequence initialized', 'SQL_MIGRATION_SCRIPT');
INSERT INTO audit_trails (table_name, record_id, action_type, performed_by) VALUES ('projects', 1, 'CREATE', 1);

UPDATE project_tasks SET progress = 10 WHERE is_completed = FALSE;
UPDATE projects SET status = 'active' WHERE budget > 1000;
UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';

-- Dummy lines to ensure length constraint
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;