DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department VARCHAR(100),
    office_location VARCHAR(100),
    hire_date DATE
);

CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_assignment VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    milestone_name VARCHAR(200),
    deadline_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    task_title VARCHAR(255),
    description TEXT,
    priority_rank INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE,
    hours_logged NUMERIC(5, 2),
    approval_status VARCHAR(20)
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON system_users TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON system_projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app_user;

GRANT SELECT ON system_users TO reporting_analyst;
GRANT SELECT ON user_profiles TO reporting_analyst;
GRANT SELECT ON system_projects TO reporting_analyst;
GRANT SELECT ON project_members TO reporting_analyst;
GRANT SELECT ON project_milestones TO reporting_analyst;
GRANT SELECT ON project_tasks TO reporting_analyst;
GRANT SELECT ON task_comments TO reporting_analyst;
GRANT SELECT ON project_assignments TO reporting_analyst;

ALTER TABLE system_users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE system_users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE system_projects ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE system_projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE system_projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN validation_code UUID;

INSERT INTO system_users (username, email, account_level) VALUES ('admin_user', 'admin@enterprise.local', 99);
INSERT INTO system_projects (project_name, budget, status) VALUES ('Core Migration', 50000.00, 'in_progress');
INSERT INTO project_tasks (task_title, description, priority_rank) VALUES ('Setup Infrastructure', 'Initial DB schema setup', 1);
INSERT INTO project_milestones (milestone_name, is_completed) VALUES ('Phase 1', FALSE);
INSERT INTO project_members (role_assignment) VALUES ('Project Manager');
INSERT INTO task_comments (comment_body) VALUES ('Starting development.');
INSERT INTO project_assignments (hours_logged, approval_status) VALUES (8.5, 'pending');
INSERT INTO user_profiles (first_name, last_name) VALUES ('John', 'Doe');

INSERT INTO system_users (username, email, account_level) VALUES ('dev_one', 'dev1@enterprise.local', 1);
INSERT INTO system_users (username, email, account_level) VALUES ('dev_two', 'dev2@enterprise.local', 1);
INSERT INTO system_projects (project_name, budget, status) VALUES ('Legacy Cleanup', 12000.00, 'planned');
INSERT INTO project_tasks (task_title, description, priority_rank) VALUES ('Cleanup logs', 'Archive old logs', 2);
INSERT INTO project_milestones (milestone_name, is_completed) VALUES ('Alpha', TRUE);
INSERT INTO project_members (role_assignment) VALUES ('Lead Developer');
INSERT INTO task_comments (comment_body) VALUES ('Drafting cleanup script.');
INSERT INTO project_assignments (hours_logged, approval_status) VALUES (4.0, 'approved');
INSERT INTO user_profiles (first_name, last_name) VALUES ('Jane', 'Smith');

INSERT INTO system_users (username, email, account_level) VALUES ('tester_one', 'test1@enterprise.local', 2);
INSERT INTO system_projects (project_name, budget, status) VALUES ('Security Audit', 8000.00, 'on_hold');
INSERT INTO project_tasks (task_title, description, priority_rank) VALUES ('Pen Test', 'Full security review', 3);
INSERT INTO project_milestones (milestone_name, is_completed) VALUES ('Beta', FALSE);
INSERT INTO project_members (role_assignment) VALUES ('QA Specialist');
INSERT INTO task_comments (comment_body) VALUES ('Security audit pending.');
INSERT INTO project_assignments (hours_logged, approval_status) VALUES (2.5, 'pending');
INSERT INTO user_profiles (first_name, last_name) VALUES ('Bob', 'Builder');