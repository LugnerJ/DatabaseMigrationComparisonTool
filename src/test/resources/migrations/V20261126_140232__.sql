DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS guest_viewer;

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    preferences_theme VARCHAR(20) DEFAULT 'light',
    login_attempts INT DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INT REFERENCES users(user_id),
    status VARCHAR(50),
    department_code VARCHAR(10),
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    priority_level INT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    estimated_hours INT,
    actual_hours INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    task_category VARCHAR(50),
    sequence_number INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (name, description, budget, owner_id) VALUES ('Project Alpha', 'Infrastructure overhaul', 50000.00, 1);
INSERT INTO projects (name, description, budget, owner_id) VALUES ('Project Beta', 'Software migration', 25000.00, 1);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Setup DB', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Config Servers', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Documentation', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Code Cleanup', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Testing', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Deployment', 5);

GRANT SELECT, INSERT, UPDATE ON users TO service_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_admin;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN region_id INT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_members ADD COLUMN assigned_department VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity_score INT;

UPDATE users SET preferences_theme = 'dark' WHERE username = 'admin_user';
UPDATE projects SET status = 'active' WHERE name = 'Project Alpha';

INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 2, 'UI Components', 12);
UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Setup DB';
UPDATE project_tasks SET actual_hours = 12 WHERE title = 'Setup DB';
UPDATE projects SET budget = 55000.00 WHERE name = 'Project Alpha';

INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@example.com');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 3, 'Developer');
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 3, 'Security Audit', 30);
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_one';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_two';
UPDATE projects SET updated_at = CURRENT_TIMESTAMP WHERE name = 'Project Beta';
UPDATE project_tasks SET severity_score = 5 WHERE title = 'Testing';
UPDATE project_tasks SET severity_score = 10 WHERE title = 'Security Audit';

INSERT INTO users (username, email) VALUES ('analyst_one', 'ana1@example.com');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 4, 'Analyst');
UPDATE project_tasks SET sequence_number = 1 WHERE title = 'Setup DB';
UPDATE project_tasks SET sequence_number = 2 WHERE title = 'Config Servers';
UPDATE project_tasks SET sequence_number = 3 WHERE title = 'Documentation';
UPDATE project_tasks SET sequence_number = 1 WHERE title = 'Code Cleanup';
UPDATE project_tasks SET sequence_number = 2 WHERE title = 'Testing';
UPDATE project_tasks SET sequence_number = 3 WHERE title = 'Deployment';

ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN lead_architect_id INT;
UPDATE projects SET lead_architect_id = 1 WHERE name = 'Project Alpha';
UPDATE projects SET lead_architect_id = 1 WHERE name = 'Project Beta';

GRANT SELECT ON projects TO guest_viewer;
GRANT SELECT ON project_tasks TO guest_viewer;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT;
UPDATE users SET bio = 'Senior Database Administrator' WHERE username = 'admin_user';
UPDATE projects SET tags = 'infrastructure, cloud' WHERE name = 'Project Alpha';
UPDATE projects SET tags = 'software, legacy' WHERE name = 'Project Beta';

ALTER TABLE project_members ADD COLUMN supervisor_id INT;
UPDATE project_members SET supervisor_id = 1 WHERE user_id = 2;
UPDATE project_members SET supervisor_id = 1 WHERE user_id = 3;
UPDATE project_tasks SET priority_label = 'HIGH' WHERE severity_score >= 8;
UPDATE project_tasks SET priority_label = 'LOW' WHERE severity_score < 8;

ALTER TABLE users ADD COLUMN avatar_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
UPDATE project_tasks SET milestone_name = 'Phase 1' WHERE project_id = 1;
UPDATE project_tasks SET milestone_name = 'Phase 1' WHERE project_id = 2;

INSERT INTO users (username, email) VALUES ('contractor_01', 'cont1@example.com');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 5, 'Consultant');
UPDATE project_tasks SET actual_hours = 0 WHERE actual_hours IS NULL;
UPDATE projects SET status = 'in-progress' WHERE status = 'active';

ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
UPDATE projects SET git_repository_url = 'https://github.com/org/alpha' WHERE name = 'Project Alpha';
UPDATE projects SET git_repository_url = 'https://github.com/org/beta' WHERE name = 'Project Beta';

ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
UPDATE users SET password_hash = 'sha256_hashed_val';
ALTER TABLE users ALTER COLUMN password_hash SET NOT NULL;

ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
UPDATE projects SET documentation_url = 'https://docs.internal/alpha' WHERE name = 'Project Alpha';
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
UPDATE project_tasks SET completion_date = CURRENT_TIMESTAMP WHERE is_completed = TRUE;