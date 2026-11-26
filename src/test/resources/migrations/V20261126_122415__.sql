DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_app;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_user_app;
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (name, description, budget, owner_id) VALUES ('Alpha', 'Core infrastructure migration', 50000.00, 1);
INSERT INTO projects (name, description, budget, owner_id) VALUES ('Beta', 'UI refinement project', 25000.00, 1);
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Setup DB', 1, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Define schemas', 1, 'PENDING');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (2, 'Design mockups', 2, 'PENDING');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
INSERT INTO users (username, email) VALUES ('dev_lead', 'lead@example.com');
INSERT INTO projects (name, description, budget, owner_id) VALUES ('Gamma', 'Analytics dashboard', 75000.00, 2);
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (3, 'Aggregate data', 1, 'PENDING');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (3, 'Visualize metrics', 2, 'PENDING');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 2, 'Lead');
UPDATE projects SET budget = budget * 1.1 WHERE project_id = 1;
UPDATE project_tasks SET status = 'COMPLETED' WHERE task_id = 1;
UPDATE users SET preferences = 'dark_mode' WHERE user_id = 1;
UPDATE users SET preferences = 'light_mode' WHERE user_id = 2;
INSERT INTO project_tasks (project_id, title, priority, status, description) VALUES (2, 'Review code', 3, 'PENDING', 'Need to review PR 101');
INSERT INTO project_tasks (project_id, title, priority, status, description) VALUES (2, 'Test deployment', 2, 'PENDING', 'Smoke testing');
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
UPDATE projects SET priority_level = 1, complexity_score = 10 WHERE project_id = 1;
UPDATE projects SET priority_level = 2, complexity_score = 5 WHERE project_id = 2;
UPDATE projects SET priority_level = 3, complexity_score = 8 WHERE project_id = 3;
INSERT INTO users (username, email) VALUES ('tester', 'tester@example.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Tester');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (2, 'Regression testing', 1, 'PENDING');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (3, 'Documentation', 3, 'PENDING');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Final cleanup', 1, 'PENDING');
UPDATE project_tasks SET estimated_hours = 10 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 15 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 5 WHERE task_id = 4;
UPDATE project_tasks SET estimated_hours = 8 WHERE task_id = 5;
UPDATE project_tasks SET estimated_hours = 12 WHERE task_id = 6;
UPDATE project_tasks SET estimated_hours = 6 WHERE task_id = 7;
UPDATE project_tasks SET estimated_hours = 4 WHERE task_id = 8;
UPDATE project_tasks SET estimated_hours = 2 WHERE task_id = 9;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
UPDATE project_tasks SET tags = 'urgent,infra' WHERE task_id = 1;
UPDATE project_tasks SET tags = 'schema,core' WHERE task_id = 2;
UPDATE project_tasks SET tags = 'design' WHERE task_id = 3;
UPDATE project_tasks SET tags = 'qa,bug' WHERE task_id = 6;
UPDATE project_tasks SET tags = 'documentation' WHERE task_id = 8;
UPDATE project_tasks SET tags = 'cleanup' WHERE task_id = 9;