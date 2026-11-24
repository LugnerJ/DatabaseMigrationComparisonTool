DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_editor;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app_users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES app_users(id),
    bio TEXT,
    last_login TIMESTAMP,
    preferences TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES app_users(id),
    role VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES app_users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES app_users(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES app_users(id),
    hours_allocated NUMERIC(10, 2)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_editor;
INSERT INTO departments (name) VALUES ('Engineering');
INSERT INTO departments (name) VALUES ('Product');
INSERT INTO app_users (username, email, department_id) VALUES ('jdoe', 'jdoe@example.com', 1);
INSERT INTO app_users (username, email, department_id) VALUES ('asmith', 'asmith@example.com', 2);
INSERT INTO projects (name, start_date, budget, status) VALUES ('Cloud Migration', '2023-01-01', 50000.00, 'active');
INSERT INTO projects (name, start_date, budget, status) VALUES ('UI Redesign', '2023-02-01', 25000.00, 'planned');
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Infrastructure Setup', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (2, 2, 'Wireframe Creation', 2);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial setup started');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Reviewing requirements');
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(10);
ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE app_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES app_users(id);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE users_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE users_profiles ADD COLUMN nationality VARCHAR(50);
INSERT INTO project_assignments (task_id, user_id, hours_allocated, phase_name, billing_rate) VALUES (1, 1, 40.00, 'Phase 1', 150.00);
INSERT INTO project_assignments (task_id, user_id, hours_allocated, phase_name, billing_rate) VALUES (2, 2, 20.00, 'Phase 1', 120.00);
UPDATE projects SET status = 'completed' WHERE id = 1;
UPDATE app_users SET is_active = FALSE WHERE id = 2;
UPDATE task_comments SET is_pinned = TRUE WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 50 WHERE id = 1;
UPDATE project_tasks SET actual_hours = 45 WHERE id = 1;
UPDATE departments SET budget_limit = 100000.00 WHERE id = 1;
UPDATE departments SET budget_limit = 50000.00 WHERE id = 2;
UPDATE users_profiles SET nationality = 'USA' WHERE user_id = 1;
UPDATE users_profiles SET nationality = 'Canada' WHERE user_id = 2;
INSERT INTO projects (name, start_date, budget, status) VALUES ('Legacy Cleanup', '2023-06-01', 10000.00, 'active');
INSERT INTO projects (name, start_date, budget, status) VALUES ('Security Audit', '2023-07-01', 30000.00, 'active');
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (3, 1, 'Data Archiving', 3);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (4, 2, 'Penetration Testing', 1);
INSERT INTO project_assignments (task_id, user_id, hours_allocated, phase_name, billing_rate) VALUES (3, 1, 10.00, 'Archiving', 100.00);
INSERT INTO project_assignments (task_id, user_id, hours_allocated, phase_name, billing_rate) VALUES (4, 2, 60.00, 'Testing', 200.00);
UPDATE project_tasks SET estimated_hours = 15 WHERE id = 3;
UPDATE project_tasks SET actual_hours = 12 WHERE id = 3;
UPDATE project_tasks SET estimated_hours = 80 WHERE id = 4;
UPDATE project_tasks SET actual_hours = 75 WHERE id = 4;
UPDATE task_comments SET reaction_count = 5 WHERE id = 2;
UPDATE task_comments SET reaction_count = 2 WHERE id = 1;
UPDATE app_users SET phone_number = '555-0101' WHERE id = 1;
UPDATE app_users SET phone_number = '555-0102' WHERE id = 2;
UPDATE app_users SET office_location = 'Building A' WHERE id = 1;
UPDATE app_users SET office_location = 'Building B' WHERE id = 2;
UPDATE projects SET priority_level = 'High' WHERE id = 1;
UPDATE projects SET priority_level = 'Medium' WHERE id = 2;
UPDATE projects SET priority_level = 'Low' WHERE id = 3;
UPDATE projects SET priority_level = 'Critical' WHERE id = 4;
UPDATE projects SET version_tag = 'v1.0' WHERE id = 1;
UPDATE projects SET version_tag = 'v0.5' WHERE id = 2;
UPDATE projects SET version_tag = 'v0.1' WHERE id = 3;
UPDATE projects SET version_tag = 'v2.0' WHERE id = 4;
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_editor;