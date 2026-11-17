DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    failed_login_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(100),
    office_location VARCHAR(100),
    phone_number VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES system_users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@enterprise.local');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (1, 'System', 'Admin', 'IT');
INSERT INTO projects (owner_id, project_name, start_date, budget) VALUES (1, 'Legacy Migration', CURRENT_DATE, 50000.00);

INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@enterprise.local');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (2, 'Developer', 'One', 'Engineering');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Contributor');

INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Cleanup legacy data', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Setup new schema', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Migrate user records', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Generate audit logs', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Validate permissions', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Optimize queries', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Run smoke tests', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Deployment', 8);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE system_users ADD COLUMN auth_method VARCHAR(20) DEFAULT 'password';
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE system_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER DEFAULT 1;
ALTER TABLE system_users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE system_users ADD COLUMN password_hash_algorithm VARCHAR(20) DEFAULT 'bcrypt';
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_members ADD COLUMN assigned_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);