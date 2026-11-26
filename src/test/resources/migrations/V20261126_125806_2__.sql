DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_attempts INT DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE REFERENCES app_users(user_id),
    full_name VARCHAR(200),
    bio TEXT,
    avatar_url VARCHAR(500),
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES app_users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES app_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES app_users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    severity INT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE app_users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_profiles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin;

GRANT SELECT ON TABLE app_users TO app_read_only;
GRANT SELECT ON TABLE user_profiles TO app_read_only;
GRANT SELECT ON TABLE projects TO app_read_only;
GRANT SELECT ON TABLE project_members TO app_read_only;
GRANT SELECT ON TABLE project_tasks TO app_read_only;

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO app_users (username, email) VALUES ('dev_user', 'dev@example.com');

INSERT INTO projects (owner_id, name, budget, status) VALUES (1, 'Alpha Project', 50000.00, 'in-progress');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Database Schema Setup', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'API Design', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Frontend Setup', 15);

INSERT INTO app_users (username, email) VALUES ('guest1', 'g1@test.com');
INSERT INTO app_users (username, email) VALUES ('guest2', 'g2@test.com');
INSERT INTO app_users (username, email) VALUES ('guest3', 'g3@test.com');
INSERT INTO app_users (username, email) VALUES ('guest4', 'g4@test.com');
INSERT INTO app_users (username, email) VALUES ('guest5', 'g5@test.com');

INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Unit Testing', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Integration Testing', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Code Review', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Deployment', 1);

INSERT INTO user_profiles (user_id, full_name, city) VALUES (1, 'Admin Name', 'New York');
INSERT INTO user_profiles (user_id, full_name, city) VALUES (2, 'Dev Name', 'San Francisco');

ALTER TABLE app_users ADD COLUMN bio_summary VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE user_profiles ADD COLUMN language_preference VARCHAR(10) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE app_users ADD COLUMN phone_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_allocated INT DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE app_users ADD COLUMN registration_ip VARCHAR(50);
ALTER TABLE project_members ADD COLUMN permissions_level VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN theme VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE app_users ADD COLUMN failed_login_count INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE projects ADD COLUMN contact_person VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(500)