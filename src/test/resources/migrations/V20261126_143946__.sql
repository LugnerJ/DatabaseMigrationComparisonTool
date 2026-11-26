DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    failed_attempts INT DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    birth_date DATE,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code VARCHAR(2),
    profile_picture_url VARCHAR(500),
    timezone VARCHAR(50) DEFAULT 'UTC',
    language_pref VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT NOT NULL REFERENCES users(user_id),
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    priority INT DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INT DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    estimated_hours FLOAT,
    actual_hours FLOAT DEFAULT 0.0,
    completion_percentage INT DEFAULT 0,
    status VARCHAR(20) DEFAULT 'todo',
    created_by INT REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL REFERENCES project_tasks(task_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    assigned_by INT REFERENCES users(user_id),
    notes TEXT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_profiles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE users TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE user_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user;
GRANT SELECT, INSERT ON TABLE project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO app_user;
GRANT SELECT, INSERT ON TABLE project_assignments TO app_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN category_id INT;
ALTER TABLE projects ADD COLUMN external_ref_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN severity_score INT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_level INT;
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN end_date TIMESTAMP;

INSERT INTO users (username, email) VALUES ('admin_root', 'admin@internal.local');
INSERT INTO users (username, email) VALUES ('standard_user', 'user@company.com');

INSERT INTO projects (owner_id, project_name, description, status) 
VALUES (1, 'Alpha Initiative', 'Core infrastructure migration project', 'in-progress');

INSERT INTO project_tasks (project_id, title, status) 
VALUES (1, 'Setup Database Schemas', 'todo');

INSERT INTO user_profiles (user_id, first_name, last_name) 
VALUES (1, 'System', 'Administrator');

INSERT INTO project_members (project_id, user_id, role_name) 
VALUES (1, 1, 'Lead Architect');

INSERT INTO task_comments (task_id, user_id, comment_text) 
VALUES (1, 1, 'Starting phase 1 of migration');

INSERT INTO project_assignments (project_id, user_id) 
VALUES (1, 1);

UPDATE projects SET budget = 50000.00 WHERE project_name = 'Alpha Initiative';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_root';
UPDATE project_tasks SET completion_percentage = 10 WHERE status = 'todo';
UPDATE user_profiles SET bio = 'I am the system administrator.' WHERE user_id = 1;
UPDATE project_members SET access_level = 5 WHERE user_id = 1;
UPDATE task_comments SET is_private = TRUE WHERE user_id = 1;
UPDATE project_assignments SET allocation_percentage = 100 WHERE user_id = 1;
UPDATE users SET login_count = 1 WHERE username = 'admin_root';
UPDATE projects SET is_public = TRUE WHERE project_name = 'Alpha Initiative';
UPDATE project_tasks SET severity_score = 5 WHERE title = 'Setup Database Schemas';