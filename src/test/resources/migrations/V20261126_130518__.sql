DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO users (username, email) VALUES ('dev_user_1', 'dev1@corp.com');
INSERT INTO users (username, email) VALUES ('dev_user_2', 'dev2@corp.com');
INSERT INTO users (username, email) VALUES ('dev_user_3', 'dev3@corp.com');
INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Alpha', 50000.00, '2023-01-01', 1);
INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Beta', 75000.00, '2023-02-01', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Designer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 4, 'Manager');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup DB', 'Initialize base schema', 1, 2);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'UI Design', 'Create mocks', 2, 3);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'Project Planning', 'Define roadmap', 1, 4);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'Resource Allocation', 'Budget split', 3, 4);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN deadline DATE;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, department) VALUES ('ghost_user', 'ghost@corp.com', 'IT');
INSERT INTO projects (project_name, budget, status) VALUES ('Gamma', 10000.00, 'Planning');
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Initial Research', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Market Analysis', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Compliance check', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Risk Assessment', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Vendor Outreach', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Fix Bug A', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Fix Bug B', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Refactor X', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Review Y', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Deploy Z', 1);
UPDATE users SET bio = 'Senior developer focused on PostgreSQL' WHERE username = 'dev_user_1';
UPDATE users SET bio = 'UX Specialist' WHERE username = 'dev_user_2';
UPDATE users SET bio = 'Project Manager' WHERE username = 'dev_user_3';
UPDATE projects SET status = 'Active' WHERE project_name = 'Alpha';
UPDATE projects SET status = 'Review' WHERE project_name = 'Beta';
UPDATE project_tasks SET severity = 'Critical' WHERE priority = 1;
UPDATE project_tasks SET severity = 'Medium' WHERE priority = 2;
UPDATE project_tasks SET severity = 'Low' WHERE priority > 2;
UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Setup DB';
UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Project Planning';
UPDATE users SET phone_number = '555-0100' WHERE username = 'dev_user_1';
UPDATE users SET phone_number = '555-0101' WHERE username = 'dev_user_2';
UPDATE users SET phone_number = '555-0102' WHERE username = 'dev_user_3';
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 2, 'Contributor');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Finalize Audit');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Approve Budget');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Client Meeting');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Sign Contract');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Final Report');
UPDATE projects SET repository_url = 'https://github.com/corp/alpha' WHERE project_name = 'Alpha';
UPDATE projects SET repository_url = 'https://github.com/corp/beta' WHERE project_name = 'Beta';
UPDATE projects SET repository_url = 'https://github.com/corp/gamma' WHERE project_name = 'Gamma';
UPDATE projects SET client_name = 'Client X' WHERE project_name = 'Alpha';
UPDATE projects SET client_name = 'Client Y' WHERE project_name = 'Beta';
UPDATE projects SET client_name = 'Client Z' WHERE project_name = 'Gamma';
UPDATE users SET office_location = 'New York' WHERE department = 'IT';
UPDATE users SET office_location = 'London' WHERE department IS NULL;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(20);
UPDATE project_tasks SET complexity_level = 'High' WHERE priority < 2;
UPDATE project_tasks SET complexity_level = 'Medium' WHERE priority = 2;
UPDATE project_tasks SET complexity_level = 'Low' WHERE priority > 2;
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Cleanup');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Archive');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Validate');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Verify');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Report');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Audit');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Review');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Prepare');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Present');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Feedback');