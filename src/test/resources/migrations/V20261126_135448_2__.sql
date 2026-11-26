DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id),
    is_completed BOOLEAN DEFAULT FALSE,
    priority_level INTEGER DEFAULT 1,
    tags TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    permissions_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    notes TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
INSERT INTO users (username, email, status, is_admin, preferences) VALUES ('admin_user', 'admin@corp.com', 'active', TRUE, 'dark_mode');
INSERT INTO users (username, email, status, is_admin, preferences) VALUES ('dev_user', 'dev@corp.com', 'active', FALSE, 'light_mode');
INSERT INTO projects (name, description, budget, owner_id) VALUES ('Migration Project', 'Database migration tasks', 50000.00, 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'developer');
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Setup Schema', 'in_progress', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Add Indexes', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Configure Roles', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Finalize Migration', 'pending', 20);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Cleanup', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Documentation', 'pending', 15);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'QA Testing', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Bug Fixes', 'pending', 8);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Performance Tuning', 'pending', 12);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Security Review', 'pending', 6);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
INSERT INTO users (username, email, status, is_admin, preferences) VALUES ('user_3', 'u3@corp.com', 'active', FALSE, 'default');
INSERT INTO users (username, email, status, is_admin, preferences) VALUES ('user_4', 'u4@corp.com', 'active', FALSE, 'default');
INSERT INTO users (username, email, status, is_admin, preferences) VALUES ('user_5', 'u5@corp.com', 'active', FALSE, 'default');
INSERT INTO users (username, email, status, is_admin, preferences) VALUES ('user_6', 'u6@corp.com', 'active', FALSE, 'default');
INSERT INTO users (username, email, status, is_admin, preferences) VALUES ('user_7', 'u7@corp.com', 'active', FALSE, 'default');
INSERT INTO users (username, email, status, is_admin, preferences) VALUES ('user_8', 'u8@corp.com', 'active', FALSE, 'default');
INSERT INTO users (username, email, status, is_admin, preferences) VALUES ('user_9', 'u9@corp.com', 'active', FALSE, 'default');
INSERT INTO users (username, email, status, is_admin, preferences) VALUES ('user_10', 'u10@corp.com', 'active', FALSE, 'default');
INSERT INTO projects (name, description, budget, owner_id) VALUES ('Proj Alpha', 'Beta phase', 1000.00, 3);
INSERT INTO projects (name, description, budget, owner_id) VALUES ('Proj Beta', 'Gamma phase', 2000.00, 3);
INSERT INTO projects (name, description, budget, owner_id) VALUES ('Proj Gamma', 'Delta phase', 3000.00, 3);
INSERT INTO projects (name, description, budget, owner_id) VALUES ('Proj Delta', 'Epsilon phase', 4000.00, 3);
INSERT INTO projects (name, description, budget, owner_id) VALUES ('Proj Epsilon', 'Zeta phase', 5000.00, 3);
INSERT INTO projects (name, description, budget, owner_id) VALUES ('Proj Zeta', 'Eta phase', 6000.00, 3);
INSERT INTO projects (name, description, budget, owner_id) VALUES ('Proj Eta', 'Theta phase', 7000.00, 3);
INSERT INTO projects (name, description, budget, owner_id) VALUES ('Proj Theta', 'Iota phase', 8000.00, 3);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (2, 'Task 1', 'todo', 1);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (2, 'Task 2', 'todo', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (2, 'Task 3', 'todo', 3);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (2, 'Task 4', 'todo', 4);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (2, 'Task 5', 'todo', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (3, 'Task 1', 'todo', 1);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (3, 'Task 2', 'todo', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (3, 'Task 3', 'todo', 3);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (3, 'Task 4', 'todo', 4);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (3, 'Task 5', 'todo', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (4, 'Task 1', 'todo', 1);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (4, 'Task 2', 'todo', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (4, 'Task 3', 'todo', 3);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (4, 'Task 4', 'todo', 4);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (4, 'Task 5', 'todo', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (5, 'Task 1', 'todo', 1);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (5, 'Task 2', 'todo', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (5, 'Task 3', 'todo', 3);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (5, 'Task 4', 'todo', 4);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (5, 'Task 5', 'todo', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (6, 'Task 1', 'todo', 1);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (6, 'Task 2', 'todo', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (6, 'Task 3', 'todo', 3);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (6, 'Task 4', 'todo', 4);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (6, 'Task 5', 'todo', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (7, 'Task 1', 'todo', 1);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (7, 'Task 2', 'todo', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (7, 'Task 3', 'todo', 3);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (7, 'Task 4', 'todo', 4);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (7, 'Task 5', 'todo', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (8, 'Task 1', 'todo', 1);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (8, 'Task 2', 'todo', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (8, 'Task 3', 'todo', 3);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (8, 'Task 4', 'todo', 4);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (8, 'Task 5', 'todo', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (9, 'Task 1', 'todo', 1);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (9, 'Task 2', 'todo', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (9, 'Task 3', 'todo', 3);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (9, 'Task 4', 'todo', 4);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (9, 'Task 5', 'todo', 5);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN office_location VARCHAR(255);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN permission_mask INTEGER;
ALTER TABLE project_members ADD COLUMN access_expiry TIMESTAMP;
UPDATE users SET department = 'Engineering' WHERE user_id = 1;
UPDATE users SET department = 'QA' WHERE user_id = 2;
UPDATE project_tasks SET is_urgent = TRUE WHERE estimated_hours > 10;
UPDATE projects SET client_name = 'Internal' WHERE budget < 5000;