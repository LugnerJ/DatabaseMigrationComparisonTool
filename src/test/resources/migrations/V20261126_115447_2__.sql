DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    user_role VARCHAR(20) DEFAULT 'member'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    notes TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(id),
    assigned_to INTEGER REFERENCES users(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER DEFAULT 1
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_viewer;

INSERT INTO users (username, email, first_name, last_name, user_role) VALUES ('admin_user', 'admin@example.com', 'Admin', 'Root', 'admin');
INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Project Alpha', 'Main development project', 1, 50000.00, 'active');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Phase One Completion', '2025-12-31');
INSERT INTO project_tasks (milestone_id, task_name, description, estimated_hours) VALUES (1, 'Database Schema Setup', 'Define all necessary tables', 20);
INSERT INTO project_members (project_id, user_id, role, is_lead) VALUES (1, 1, 'Project Lead', TRUE);

INSERT INTO users (username, email, first_name, last_name) VALUES ('john_doe', 'john@example.com', 'John', 'Doe');
INSERT INTO users (username, email, first_name, last_name) VALUES ('jane_smith', 'jane@example.com', 'Jane', 'Smith');
INSERT INTO users (username, email, first_name, last_name) VALUES ('bob_jones', 'bob@example.com', 'Bob', 'Jones');
INSERT INTO users (username, email, first_name, last_name) VALUES ('alice_w', 'alice@example.com', 'Alice', 'Wonder');

INSERT INTO project_milestones (project_id, title, due_date, completion_percentage) VALUES (1, 'UI Design', '2026-01-15', 50);
INSERT INTO project_tasks (milestone_id, task_name, estimated_hours, status) VALUES (2, 'Login Page', 10, 'in_progress');
INSERT INTO project_tasks (milestone_id, task_name, estimated_hours, status) VALUES (2, 'Dashboard', 15, 'todo');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN manager_id INTEGER REFERENCES users(id);

COMMENT ON TABLE users IS 'Table to store platform users';
COMMENT ON COLUMN users.username IS 'Unique login identifier';
COMMENT ON TABLE projects IS 'Active company projects';
COMMENT ON COLUMN projects.budget IS 'Approved project budget in USD';

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Designer');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'in_progress' WHERE id = 1;

INSERT INTO project_tasks (milestone_id, task_name, estimated_hours) VALUES (1, 'Testing', 5);
INSERT INTO project_tasks (milestone_id, task_name, estimated_hours) VALUES (1, 'Code Review', 8);

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT * FROM users WHERE user_role = 'admin';