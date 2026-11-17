DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_system(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    task_name VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

INSERT INTO users_system (username, email) VALUES ('admin_user', 'admin@corp.local');
INSERT INTO projects (project_name, status, budget) VALUES ('Alpha Infrastructure', 'ACTIVE', 50000.00);

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Initial Setup', 1 
FROM projects 
WHERE project_name = 'Alpha Infrastructure';

GRANT SELECT ON users_system TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_members TO app_readonly;
GRANT SELECT ON project_tasks TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE users_system TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin;

ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS department VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;

INSERT INTO users_system (username, email) VALUES ('dev_user', 'dev@corp.local');
INSERT INTO project_members (project_id, user_id, role) 
SELECT p.project_id, u.user_id, 'Developer' 
FROM projects p, users_system u 
WHERE p.project_name = 'Alpha Infrastructure' 
AND u.username = 'dev_user';

UPDATE project_tasks SET details = 'Standard migration tasks' WHERE task_name = 'Initial Setup';
UPDATE projects SET description = 'Migrating all core services' WHERE project_name = 'Alpha Infrastructure';

CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_user_email ON users_system(email);

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Database Indexing', 2 
FROM projects WHERE project_name = 'Alpha Infrastructure';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Security Hardening', 1 
FROM projects WHERE project_name = 'Alpha Infrastructure';

UPDATE users_system SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';

ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE users_system ALTER COLUMN is_active SET DEFAULT TRUE;

INSERT INTO project_members (project_id, user_id, role) 
SELECT p.project_id, u.user_id, 'Manager' 
FROM projects p, users_system u 
WHERE p.project_name = 'Alpha Infrastructure' 
AND u.username = 'admin_user';

UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Initial Setup';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;

SELECT COUNT(*) FROM users_system;
SELECT project_name FROM projects WHERE budget > 1000;

INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 1', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 2', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 3', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 4', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 5', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 6', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 7', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 8', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 9', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 10', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 11', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 12', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 13', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 14', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 15', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 16', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 17', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 18', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 19', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 20', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 21', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 22', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 23', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 24', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 25', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 26', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 27', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 28', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 29', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 30', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 31', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 32', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 33', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 34', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 35', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 36', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 37', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 38', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 39', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 40', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 41', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 42', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 43', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 44', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 45', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 46', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 47', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 48', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 49', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Filler Task 50', 5)