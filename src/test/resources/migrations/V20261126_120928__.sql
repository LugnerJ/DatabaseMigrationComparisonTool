DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title VARCHAR(500),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;

INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO projects (project_name, owner_id, budget, start_date, status) 
VALUES ('Apollo', 1, 50000.00, '2023-01-01', 'Active');
INSERT INTO project_tasks (project_id, task_title, priority, is_completed) 
VALUES (1, 'Initial Setup', 1, FALSE);

INSERT INTO users (username, email) VALUES ('dev1', 'dev1@corp.com');
INSERT INTO users (username, email) VALUES ('dev2', 'dev2@corp.com');
INSERT INTO users (username, email) VALUES ('dev3', 'dev3@corp.com');
INSERT INTO users (username, email) VALUES ('dev4', 'dev4@corp.com');
INSERT INTO users (username, email) VALUES ('dev5', 'dev5@corp.com');
INSERT INTO users (username, email) VALUES ('dev6', 'dev6@corp.com');
INSERT INTO users (username, email) VALUES ('dev7', 'dev7@corp.com');
INSERT INTO users (username, email) VALUES ('dev8', 'dev8@corp.com');
INSERT INTO users (username, email) VALUES ('dev9', 'dev9@corp.com');
INSERT INTO users (username, email) VALUES ('dev10', 'dev10@corp.com');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 5, 'Contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 6, 'Contributor');

INSERT INTO project_tasks (project_id, task_title, priority, is_completed) VALUES (1, 'Refactor Auth', 2, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, is_completed) VALUES (1, 'Database Indexing', 3, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, is_completed) VALUES (1, 'UI Layout', 1, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, is_completed) VALUES (1, 'API Docs', 4, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, is_completed) VALUES (1, 'Log rotation', 2, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, is_completed) VALUES (1, 'Email Integration', 5, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, is_completed) VALUES (1, 'Cleanup', 1, FALSE);

ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN created_by_id INTEGER;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN shift_start TIME;
ALTER TABLE users ADD COLUMN shift_end TIME;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN;

INSERT INTO users (username, email, phone_number, department) VALUES ('ghost', 'ghost@corp.com', '555-0101', 'IT');
INSERT INTO users (username, email, phone_number, department) VALUES ('shadow', 'shadow@corp.com', '555-0102', 'IT');
INSERT INTO users (username, email, phone_number, department) VALUES ('specter', 'specter@corp.com', '555-0103', 'Security');
INSERT INTO users (username, email, phone_number, department) VALUES ('wraith', 'wraith@corp.com', '555-0104', 'Security');
INSERT INTO users (username, email, phone_number, department) VALUES ('phantom', 'phantom@corp.com', '555-0105', 'HR');

UPDATE projects SET description = 'Main platform development' WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 10, actual_hours = 2 WHERE project_id = 1;
UPDATE project_members SET access_level = 5, is_remote = TRUE WHERE project_id = 1;
UPDATE users SET office_location = 'New York' WHERE user_id > 0;
UPDATE users SET shift_start = '09:00:00', shift_end = '17:00:00' WHERE user_id > 0;

INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Migration Task 1', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Migration Task 2', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Migration Task 3', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Migration Task 4', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Migration Task 5', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Migration Task 6', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Migration Task 7', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Migration Task 8', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Migration Task 9', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Migration Task 10', 5);

UPDATE projects SET last_updated = CURRENT_TIMESTAMP WHERE project_id = 1;

INSERT INTO users (username, email) VALUES ('extra1', 'e1@corp.com');
INSERT INTO users (username, email) VALUES ('extra2', 'e2@corp.com');
INSERT INTO users (username, email) VALUES ('extra3', 'e3@corp.com');
INSERT INTO users (username, email) VALUES ('extra4', 'e4@corp.com');
INSERT INTO users (username, email) VALUES ('extra5', 'e5@corp.com');
INSERT INTO users (username, email) VALUES ('extra6', 'e6@corp.com');
INSERT INTO users (username, email) VALUES ('extra7', 'e7@corp.com');
INSERT INTO users (username, email) VALUES ('extra8', 'e8@corp.com');
INSERT INTO users (username, email) VALUES ('extra9', 'e9@corp.com');
INSERT INTO users (username, email) VALUES ('extra10', 'e10@corp.com');

UPDATE users SET department = 'Research' WHERE user_id > 15;
UPDATE project_tasks SET comments = 'Standard issue' WHERE actual_hours IS NULL;
UPDATE projects SET budget = budget + 1000 WHERE status = 'Active';
UPDATE project_members SET access_level = 1 WHERE role = 'Contributor';
UPDATE users SET is_active = FALSE WHERE username LIKE 'extra%';

INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Finalization', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Cleanup Phase', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Audit Log', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Backup Check', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Performance Tuning', 5)