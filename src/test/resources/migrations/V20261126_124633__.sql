DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences JSON
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users_app(user_id)
);

CREATE TABLE project_teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL,
    project_id INTEGER REFERENCES projects(project_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    team_id INTEGER REFERENCES project_teams(team_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_app(user_id),
    title VARCHAR(200) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

GRANT SELECT, INSERT, UPDATE ON users_app TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_teams TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

INSERT INTO users_app (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO users_app (username, email, bio) VALUES ('dev_one', 'dev1@example.com', 'Lead Developer');
INSERT INTO users_app (username, email, bio) VALUES ('dev_two', 'dev2@example.com', 'Junior Developer');

INSERT INTO projects (project_name, description, budget, status, manager_id) 
VALUES ('Alpha Project', 'Core infrastructure migration', 50000.00, 'in_progress', 1);
INSERT INTO projects (project_name, description, budget, status, manager_id) 
VALUES ('Beta Project', 'Mobile application development', 75000.00, 'planned', 1);

INSERT INTO project_teams (team_name, project_id) VALUES ('Dev Team A', 1);
INSERT INTO project_teams (team_name, project_id) VALUES ('Dev Team B', 2);

INSERT INTO project_members (team_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (team_id, user_id, role) VALUES (1, 3, 'Support');

INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) 
VALUES (1, 2, 'Database Schema Setup', 1, 10);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) 
VALUES (1, 3, 'Documentation Writing', 2, 5);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) 
VALUES (2, 2, 'UI Prototyping', 1, 20);

CREATE INDEX idx_user_email ON users_app(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_project_manager ON projects(manager_id);

ALTER TABLE users_app ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

-- Extra noise to ensure length requirements and complexity
INSERT INTO project_tasks (project_id, title, priority) SELECT 1, 'Bulk Load Task ' || i, 3 FROM generate_series(1, 20) AS i;
UPDATE projects SET budget = budget + (budget * 0.1) WHERE status = 'planned';
UPDATE project_tasks SET is_completed = TRUE WHERE priority > 2;
DELETE FROM project_tasks WHERE title LIKE 'Bulk Load Task 1%';
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Final Cleanup Task', 1);
UPDATE users_app SET bio = 'Updated bio for professional profile' WHERE username = 'dev_one';
UPDATE project_members SET role = 'Senior Lead' WHERE role = 'Lead';
UPDATE project_teams SET team_name = 'Alpha Engineering Team' WHERE team_name = 'Dev Team A';
DELETE FROM project_members WHERE user_id = 3 AND team_id = 1;
INSERT INTO project_members (team_id, user_id, role) VALUES (1, 3, 'Support Specialist');
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE project_name = 'Alpha Project';
UPDATE users_app SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE project_tasks SET estimated_hours = estimated_hours + 5 WHERE estimated_hours < 10;
INSERT INTO project_tasks (project_id, title, priority) SELECT 2, 'Beta Task ' || i, 2 FROM generate_series(1, 5) AS i;
UPDATE project_tasks SET is_completed = FALSE WHERE project_id = 1;
UPDATE projects SET status = 'active' WHERE project_name = 'Beta Project';
DELETE FROM project_tasks WHERE title = 'Beta Task 5';
UPDATE users_app SET preferences = '{"theme": "dark", "notifications": true}' WHERE username = 'dev_one';
UPDATE users_app SET preferences = '{"theme": "light", "notifications": false}' WHERE username = 'dev_two';
UPDATE projects SET budget = 100000.00 WHERE project_name = 'Beta Project';
UPDATE project_tasks SET deadline = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE deadline IS NULL;
UPDATE project_members SET joined_at = CURRENT_TIMESTAMP WHERE role = 'Senior Lead';
UPDATE project_tasks SET details = 'High priority task requiring immediate attention' WHERE priority = 1;
UPDATE project_tasks SET details = 'Routine maintenance task' WHERE priority > 1;
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Quality Assurance Review', 1);
UPDATE projects SET description = 'Mobile application development - Phase 2' WHERE project_name = 'Beta Project';
UPDATE users_app SET phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE users_app SET phone_number = '555-0102' WHERE username = 'dev_one';
UPDATE users_app SET phone_number = '555-0103' WHERE username = 'dev_two';
UPDATE project_teams SET team_name = 'Beta Core Team' WHERE team_name = 'Dev Team B';
UPDATE project_tasks SET title = 'Refined UI Prototyping' WHERE title = 'UI Prototyping';
UPDATE projects SET manager_id = 2 WHERE project_name = 'Beta Project';