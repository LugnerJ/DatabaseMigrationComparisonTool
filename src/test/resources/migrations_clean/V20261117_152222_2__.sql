DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS teams;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50),
    department VARCHAR(100),
    office_location VARCHAR(100),
    manager_id INTEGER
);
CREATE TABLE teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    leader_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    team_id INTEGER REFERENCES teams(team_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority VARCHAR(50),
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
INSERT INTO users (username, email, full_name, account_status) VALUES ('admin_user', 'admin@example.com', 'System Admin', 'active');
INSERT INTO teams (team_name, description) VALUES ('Engineering', 'Core product development team');
INSERT INTO projects (project_name, status, budget) VALUES ('Migration Alpha', 'in-progress', 50000.00);
INSERT INTO tasks (title, description, priority, status) VALUES ('Initial setup', 'Setup database structure', 'high', 'pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration step started');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Phase 1 Complete', '2024-12-31');
UPDATE users SET department = 'IT' WHERE username = 'admin_user';
UPDATE projects SET status = 'active' WHERE project_name = 'Migration Alpha';
INSERT INTO users (username, email, full_name) VALUES ('dev1', 'dev1@example.com', 'Developer One');
INSERT INTO users (username, email, full_name) VALUES ('dev2', 'dev2@example.com', 'Developer Two');
INSERT INTO team_members (team_id, user_id, role) VALUES (1, 2, 'member');
INSERT INTO team_members (team_id, user_id, role) VALUES (1, 3, 'member');
UPDATE tasks SET assigned_to = 2 WHERE title = 'Initial setup';
INSERT INTO tasks (title, project_id, priority, status) VALUES ('Code Review', 1, 'medium', 'todo');
INSERT INTO tasks (title, project_id, priority, status) VALUES ('Documentation', 1, 'low', 'todo');
INSERT INTO tasks (title, project_id, priority, status) VALUES ('Deployment', 1, 'high', 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Ready for review');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Review approved');
UPDATE projects SET budget = 60000.00 WHERE project_name = 'Migration Alpha';
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE teams ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE team_members ADD COLUMN reports_to INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE teams ALTER COLUMN team_name SET NOT NULL;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
INSERT INTO users (username, email, full_name) VALUES ('manager1', 'manager1@example.com', 'Manager One');
UPDATE teams SET leader_id = 4 WHERE team_name = 'Engineering';
INSERT INTO projects (project_name, status, budget) VALUES ('Beta Release', 'planning', 20000.00);
INSERT INTO tasks (title, project_id, priority, status) VALUES ('Beta Testing', 2, 'high', 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 4, 'Beta project initialized');
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 4);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (2, 'Beta Milestone 1', '2025-06-30');
UPDATE users SET office_location = 'Building A' WHERE department = 'IT';
UPDATE projects SET priority_level = 1 WHERE project_name = 'Migration Alpha';
UPDATE projects SET priority_level = 2 WHERE project_name = 'Beta Release';
UPDATE tasks SET complexity_score = 5 WHERE title = 'Initial setup';
UPDATE tasks SET complexity_score = 3 WHERE title = 'Code Review';
UPDATE tasks SET complexity_score = 2 WHERE title = 'Documentation';
UPDATE tasks SET complexity_score = 8 WHERE title = 'Deployment';
UPDATE task_comments SET is_flagged = FALSE;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET owner_id = 4 WHERE project_id = 1;
UPDATE projects SET owner_id = 4 WHERE project_id = 2;
INSERT INTO team_members (team_id, user_id, role) VALUES (1, 4, 'lead');
UPDATE tasks SET status = 'in-progress' WHERE title = 'Initial setup';
UPDATE projects SET status = 'active' WHERE project_id = 2;
UPDATE tasks SET status = 'done' WHERE title = 'Code Review';
UPDATE task_comments SET comment_text = 'Task finalized' WHERE comment_text = 'Review approved';
UPDATE users SET phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE users SET phone_number = '555-0102' WHERE username = 'dev1';
UPDATE users SET phone_number = '555-0103' WHERE username = 'dev2';
UPDATE users SET phone_number = '555-0104' WHERE username = 'manager1';
UPDATE teams SET description = 'Main Engineering group' WHERE team_name = 'Engineering';
UPDATE project_milestones SET description = 'Basic infrastructure' WHERE milestone_name = 'Phase 1 Complete';
UPDATE project_milestones SET description = 'Feature parity' WHERE milestone_name = 'Beta Milestone 1';
UPDATE tasks SET due_date = '2024-12-01 17:00:00' WHERE title = 'Initial setup';
UPDATE tasks SET due_date = '2024-12-15 17:00:00' WHERE title = 'Code Review';
UPDATE tasks SET due_date = '2024-12-20 17:00:00' WHERE title = 'Documentation';
UPDATE tasks SET due_date = '2024-12-25 17:00:00' WHERE title = 'Deployment';
UPDATE tasks SET due_date = '2025-01-15 17:00:00' WHERE title = 'Beta Testing'