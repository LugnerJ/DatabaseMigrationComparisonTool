DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS reporting_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    bio TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(100) DEFAULT 'UTC'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_details (
    detail_id SERIAL PRIMARY KEY,
    project_id INTEGER UNIQUE REFERENCES projects(project_id),
    description TEXT,
    repository_url VARCHAR(500),
    documentation_url VARCHAR(500),
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_priority INTEGER DEFAULT 1,
    assigned_user_id INTEGER REFERENCES users(user_id),
    deadline TIMESTAMP
);

CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_admin;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO user_profiles (user_id, bio, phone_number) VALUES (1, 'System Administrator', '123-456-7890');
INSERT INTO user_profiles (user_id, bio, phone_number) VALUES (2, 'Lead Developer', '098-765-4321');
INSERT INTO projects (project_name, budget, status) VALUES ('Database Migration', 50000.00, 'Active');
INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Infrastructure', 75000.00, 'Planning');
INSERT INTO project_details (project_id, description, is_public) VALUES (1, 'Migrating legacy data to PostgreSQL', TRUE);
INSERT INTO project_details (project_id, description, is_public) VALUES (2, 'Setting up CI/CD pipeline', FALSE);
INSERT INTO project_tasks (project_id, task_title, task_priority, assigned_user_id) VALUES (1, 'Schema Design', 3, 2);
INSERT INTO project_tasks (project_id, task_title, task_priority, assigned_user_id) VALUES (1, 'Data Migration Script', 2, 2);
INSERT INTO project_tasks (project_id, task_title, task_priority, assigned_user_id) VALUES (2, 'Terraform Setup', 1, 1);
INSERT INTO project_memberships (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_memberships (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_memberships (project_id, user_id, role_name) VALUES (2, 1, 'Manager');

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_memberships ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET version_tag = 'v1.0.0' WHERE project_name = 'Database Migration';
UPDATE projects SET version_tag = 'v0.1.0' WHERE project_name = 'Cloud Infrastructure';
UPDATE project_tasks SET estimated_hours = 20 WHERE task_title = 'Schema Design';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_title = 'Data Migration Script';
UPDATE project_tasks SET estimated_hours = 15 WHERE task_title = 'Terraform Setup';
UPDATE user_profiles SET internal_code = 'ADM01' WHERE user_id = 1;
UPDATE user_profiles SET internal_code = 'DEV01' WHERE user_id = 2;

CREATE VIEW active_tasks AS SELECT t.task_title, p.project_name, u.username FROM project_tasks t JOIN projects p ON t.project_id = p.project_id JOIN users u ON t.assigned_user_id = u.user_id;

INSERT INTO users (username, email) VALUES ('test_user', 'test@test.com');
INSERT INTO user_profiles (user_id, bio) VALUES (3, 'Temporary account');
DELETE FROM project_tasks WHERE task_title = 'Non-existent';
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (2, 'Cleanup task', 5);
UPDATE project_memberships SET role_name = 'Senior Developer' WHERE user_id = 2;
UPDATE projects SET budget = budget + 1000 WHERE status = 'Active';
ALTER TABLE users ADD COLUMN department VARCHAR(100);
UPDATE users SET department = 'Engineering' WHERE username = 'dev_user';
UPDATE users SET department = 'IT' WHERE username = 'admin_user';
INSERT INTO users (username, email) VALUES ('hr_user', 'hr@test.com');
INSERT INTO user_profiles (user_id, bio) VALUES (4, 'Human Resources');
UPDATE users SET department = 'HR' WHERE username = 'hr_user';
DELETE FROM project_memberships WHERE project_id = 1 AND user_id = 3;
INSERT INTO projects (project_name, budget, status) VALUES ('Internal Audit', 10000.00, 'Pending');
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (3, 'Compliance review', 10);
UPDATE project_tasks SET estimated_hours = estimated_hours + 5 WHERE estimated_hours < 10;
ALTER TABLE project_details ADD COLUMN last_audit DATE;
UPDATE project_details SET last_audit = CURRENT_DATE WHERE is_public = TRUE;
DELETE FROM user_profiles WHERE bio = 'Temporary account';
DELETE FROM users WHERE username = 'test_user';
INSERT INTO users (username, email, department) VALUES ('audit_user', 'audit@test.com', 'Legal');
INSERT INTO user_profiles (user_id, bio) VALUES (5, 'Audit officer');
UPDATE project_memberships SET is_active = FALSE WHERE role_name = 'Junior';
UPDATE projects SET status = 'Completed' WHERE project_name = 'Database Migration';
UPDATE projects SET status = 'Active' WHERE project_name = 'Cloud Infrastructure';
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
UPDATE projects SET priority_level = 5 WHERE status = 'Active';
UPDATE projects SET priority_level = 1 WHERE status = 'Completed';
UPDATE projects SET priority_level = 3 WHERE status = 'Planning';
INSERT INTO project_tasks (project_id, task_title) VALUES (2, 'Deployment');
UPDATE project_tasks SET estimated_hours = 8 WHERE task_title = 'Deployment';
ALTER TABLE user_profiles ADD COLUMN nickname VARCHAR(50);
UPDATE user_profiles SET nickname = 'Admin' WHERE user_id = 1;
UPDATE user_profiles SET nickname = 'Dev' WHERE user_id = 2;
INSERT INTO users (username, email, department) VALUES ('intern_user', 'intern@test.com', 'Engineering');
INSERT INTO user_profiles (user_id, bio, nickname) VALUES (6, 'Intern', 'Junior');
DELETE FROM user_profiles WHERE nickname = 'Junior';
DELETE FROM users WHERE username = 'intern_user';
UPDATE project_details SET documentation_url = 'https://docs.internal' WHERE project_id = 1;
UPDATE project_details SET documentation_url = 'https://docs.infra' WHERE project_id = 2;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'Pending';
UPDATE project_tasks SET status = 'Completed' WHERE task_title = 'Schema Design';
UPDATE project_tasks SET status = 'In Progress' WHERE task_title = 'Data Migration Script';
UPDATE project_tasks SET status = 'Pending' WHERE task_title = 'Terraform Setup';
UPDATE project_tasks SET status = 'Pending' WHERE task_title = 'Deployment';
UPDATE project_tasks SET status = 'Pending' WHERE task_title = 'Compliance review';
UPDATE project_tasks SET status = 'Pending' WHERE task_title = 'Cleanup task';
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER REFERENCES users(user_id);
UPDATE projects SET created_by_user_id = 1 WHERE project_id = 1;
UPDATE projects SET created_by_user_id = 2 WHERE project_id = 2;
UPDATE projects SET created_by_user_id = 1 WHERE project_id = 3;
INSERT INTO users (username, email, department) VALUES ('manager_user', 'manager@test.com', 'Management');
INSERT INTO user_profiles (user_id, bio, nickname) VALUES (7, 'Manager', 'Lead');
UPDATE projects SET created_by_user_id = 7 WHERE project_id = 2;
ALTER TABLE project_memberships ADD COLUMN access_level VARCHAR(20) DEFAULT 'Standard';
UPDATE project_memberships SET access_level = 'Admin' WHERE role_name = 'Manager';
UPDATE project_memberships SET access_level = 'Limited' WHERE role_name = 'Developer';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'manager_user';
UPDATE user_profiles SET phone_number = '111-222-3333' WHERE user_id = 7;
DELETE FROM project_memberships WHERE user_id = 7;
INSERT INTO project_memberships (project_id, user_id, role_name, access_level) VALUES (3, 7, 'Supervisor', 'Admin');