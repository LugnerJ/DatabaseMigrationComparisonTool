DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS user_accounts;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS application_user;
CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE user_accounts (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES user_accounts(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    created_by INTEGER REFERENCES user_accounts(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'TODO',
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES user_accounts(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    author_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON user_accounts TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_admin;
GRANT SELECT ON user_accounts TO application_user;
GRANT SELECT ON users_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT ON task_comments TO application_user;
GRANT SELECT ON project_assignments TO application_user;
INSERT INTO user_accounts (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO user_accounts (username, email) VALUES ('standard_user', 'user@example.com');
INSERT INTO projects (project_name, project_code, budget, created_by) VALUES ('Database Migration', 'DBM-001', 50000.00, 1);
INSERT INTO projects (project_name, project_code, budget, created_by) VALUES ('Cloud Infrastructure', 'CLD-002', 75000.00, 1);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Schema Design', 'IN_PROGRESS', 1);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Table Creation', 'TODO', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (2, 'Networking Setup', 'TODO', 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial phase started.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Design looks good.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'DevOps');
ALTER TABLE user_accounts ADD COLUMN last_login TIMESTAMP;
ALTER TABLE user_accounts ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE user_accounts ALTER COLUMN username TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE VARCHAR(4000);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(400);
ALTER TABLE users_profiles ALTER COLUMN first_name TYPE VARCHAR(200);
ALTER TABLE users_profiles ALTER COLUMN last_name TYPE VARCHAR(200);
ALTER TABLE project_assignments ALTER COLUMN role_name TYPE VARCHAR(200);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE user_accounts ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE user_accounts ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN department VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(1000);
ALTER TABLE users_profiles ADD COLUMN internal_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE user_accounts ADD COLUMN language_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(300);
ALTER TABLE project_tasks ADD COLUMN milestone VARCHAR(200);
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN profile_picture_url VARCHAR(2000);
ALTER TABLE project_assignments ADD COLUMN project_role_description TEXT;
ALTER TABLE user_accounts ADD COLUMN preferred_theme VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(300);
ALTER TABLE project_assignments ADD COLUMN availability_status VARCHAR(100);
ALTER TABLE user_accounts ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE users_profiles ADD COLUMN nationality VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;