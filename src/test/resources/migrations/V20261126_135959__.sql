DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS reporter_user;
DROP USER IF EXISTS admin_user;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporter_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES application_users(user_id),
    bio TEXT,
    last_login TIMESTAMP,
    preferences_theme VARCHAR(50) DEFAULT 'light'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to_user_id INTEGER REFERENCES application_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES application_users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role_name VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE ON application_users TO admin_user;
GRANT SELECT, INSERT, UPDATE ON users_metadata TO admin_user;
GRANT SELECT, INSERT, UPDATE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO admin_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO admin_user;
GRANT SELECT ON application_users TO reporter_user;
GRANT SELECT ON projects TO reporter_user;
GRANT SELECT ON project_tasks TO reporter_user;
GRANT SELECT ON task_comments TO reporter_user;
GRANT SELECT ON project_assignments TO reporter_user;
INSERT INTO application_users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO application_users (username, email) VALUES ('reporter', 'reporter@system.local');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Alpha', 10000.00, '2023-01-01');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Initial Setup', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Started work', 1);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Viewer');
ALTER TABLE application_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE application_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE application_users ADD COLUMN department VARCHAR(100);
ALTER TABLE application_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE application_users ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE application_users ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE application_users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE application_users ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE application_users ADD COLUMN hire_date DATE;
ALTER TABLE application_users ADD COLUMN termination_date DATE;
ALTER TABLE application_users ADD COLUMN reports_to_user_id INTEGER;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;