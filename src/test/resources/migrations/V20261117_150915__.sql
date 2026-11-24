DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS application_service;
CREATE USER application_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE users_metadata (
    meta_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    bio TEXT,
    preferences TEXT,
    theme_setting VARCHAR(20),
    language_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    owner_id INTEGER NOT NULL REFERENCES app_users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_metadata TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_service;
INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (name, owner_id, budget, status) VALUES ('Initial Project', 1, 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database Setup', 1, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'API Documentation', 2, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Frontend Layout', 3, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Security Audit', 1, 15);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'CI/CD Pipeline', 2, 8);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Unit Testing', 3, 25);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Integration Testing', 2, 12);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Deployment Prep', 1, 5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Data Migration', 3, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Logging Implementation', 2, 6);
ALTER TABLE app_users ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE app_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
INSERT INTO app_users (username, email, middle_name, phone_number) VALUES ('dev_one', 'dev1@example.com', 'A', '555-0101');
INSERT INTO app_users (username, email, middle_name, phone_number) VALUES ('dev_two', 'dev2@example.com', 'B', '555-0102');
INSERT INTO app_users (username, email, middle_name, phone_number) VALUES ('dev_three', 'dev3@example.com', 'C', '555-0103');
INSERT INTO app_users (username, email, middle_name, phone_number) VALUES ('dev_four', 'dev4@example.com', 'D', '555-0104');
INSERT INTO app_users (username, email, middle_name, phone_number) VALUES ('dev_five', 'dev5@example.com', 'E', '555-0105');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Designer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 5, 'QA');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 6, 'Architect');
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score) VALUES (1, 'Task A', 2, 5);
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score) VALUES (1, 'Task B', 3, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score) VALUES (1, 'Task C', 4, 8);
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score) VALUES (1, 'Task D', 5, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score) VALUES (1, 'Task E', 6, 9);
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score) VALUES (1, 'Task F', 2, 4);
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score) VALUES (1, 'Task G', 3, 6);
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score) VALUES (1, 'Task H', 4, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score) VALUES (1, 'Task I', 5, 7);
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score) VALUES (1, 'Task J', 6, 5);
UPDATE projects SET description = 'Main platform development' WHERE project_id = 1;
UPDATE app_users SET office_location = 'New York' WHERE user_id = 1;
UPDATE app_users SET office_location = 'London' WHERE user_id = 2;
UPDATE app_users SET office_location = 'Tokyo' WHERE user_id = 3;
UPDATE app_users SET office_location = 'Berlin' WHERE user_id = 4;
UPDATE app_users SET office_location = 'Sydney' WHERE user_id = 5;
UPDATE app_users SET office_location = 'Toronto' WHERE user_id = 6;
UPDATE project_tasks SET is_flagged = TRUE WHERE priority = 1;
UPDATE project_tasks SET sub_task_count = 2 WHERE task_id = 1;
UPDATE project_tasks SET sub_task_count = 5 WHERE task_id = 2;
UPDATE project_tasks SET sub_task_count = 1 WHERE task_id = 3;
UPDATE project_tasks SET sub_task_count = 0 WHERE task_id = 4;
UPDATE project_tasks SET sub_task_count = 3 WHERE task_id = 5;
UPDATE project_tasks SET sub_task_count = 1 WHERE task_id = 6;
UPDATE project_tasks SET sub_task_count = 4 WHERE task_id = 7;
UPDATE project_tasks SET sub_task_count = 2 WHERE task_id = 8;
UPDATE project_tasks SET sub_task_count = 0 WHERE task_id = 9;
UPDATE project_tasks SET sub_task_count = 6 WHERE task_id = 10;
INSERT INTO users_metadata (user_id, bio, theme_setting) VALUES (1, 'SysAdmin', 'Dark');
INSERT INTO users_metadata (user_id, bio, theme_setting) VALUES (2, 'Backend dev', 'Light');
INSERT INTO users_metadata (user_id, bio, theme_setting) VALUES (3, 'Fullstack', 'Dark');
INSERT INTO users_metadata (user_id, bio, theme_setting) VALUES (4, 'UI/UX', 'Light');
INSERT INTO users_metadata (user_id, bio, theme_setting) VALUES (5, 'QA Engineer', 'Dark');
INSERT INTO users_metadata (user_id, bio, theme_setting) VALUES (6, 'Cloud Arch', 'Dark');
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN access_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN migration_ready BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN department VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN approved_by INTEGER REFERENCES app_users(user_id);
UPDATE project_tasks SET difficulty_level = 'Hard' WHERE complexity_score > 7;
UPDATE project_tasks SET difficulty_level = 'Medium' WHERE complexity_score BETWEEN 4 AND 7;
UPDATE project_tasks SET difficulty_level = 'Easy' WHERE complexity_score < 4;
UPDATE project_members SET department = 'Engineering' WHERE role = 'Developer';
UPDATE project_members SET department = 'Design' WHERE role = 'Designer';
UPDATE project_members SET department = 'QA' WHERE role = 'QA';
UPDATE project_members SET department = 'Management' WHERE role = 'Architect';
UPDATE projects SET access_code = 'P1-2024' WHERE project_id = 1;
UPDATE projects SET priority_level = 10 WHERE project_id = 1;
ALTER TABLE app_users ADD COLUMN employee_id SERIAL;
ALTER TABLE app_users ADD COLUMN hire_date DATE;
ALTER TABLE app_users ADD COLUMN job_title VARCHAR(50);
UPDATE app_users SET hire_date = CURRENT_DATE WHERE user_id = 1;
UPDATE app_users SET hire_date = CURRENT_DATE WHERE user_id = 2;
UPDATE app_users SET hire_date = CURRENT_DATE WHERE user_id = 3;
UPDATE app_users SET hire_date = CURRENT_DATE WHERE user_id = 4;
UPDATE app_users SET hire_date = CURRENT_DATE WHERE user_id = 5;
UPDATE app_users SET hire_date = CURRENT_DATE WHERE user_id = 6;
UPDATE app_users SET job_title = 'Director' WHERE user_id = 1;
UPDATE app_users SET job_title = 'Developer' WHERE user_id = 2;
UPDATE app_users SET job_title = 'Developer' WHERE user_id = 3;
UPDATE app_users SET job_title = 'Designer' WHERE user_id = 4;
UPDATE app_users SET job_title = 'Tester' WHERE user_id = 5;
UPDATE app_users SET job_title = 'Architect' WHERE user_id = 6;