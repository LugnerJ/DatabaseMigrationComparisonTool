DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences TEXT,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(50),
    department_id INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    description TEXT,
    priority INTEGER,
    manager_id INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT,
    category_code VARCHAR(10)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    efficiency_rating INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_type VARCHAR(100),
    dependency_task_id INTEGER,
    comments TEXT
);
INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@internal.org', 'System Administrator');
INSERT INTO users (username, email, bio) VALUES ('dev1', 'dev1@internal.org', 'Frontend Developer');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha', 50000.00, 'in_progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta', 75000.00, 'planning');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Initial Setup', 20);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN password_hash TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
INSERT INTO users (username, email) VALUES ('temp_user_1', 'temp1@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_2', 'temp2@example.com');
INSERT INTO projects (project_name, budget) VALUES ('Gamma', 10000.00);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Dev');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Design Docs');
UPDATE users SET is_active = FALSE WHERE username = 'temp_user_1';
UPDATE projects SET status = 'completed' WHERE project_name = 'Alpha';
UPDATE project_tasks SET completed = TRUE WHERE title = 'Initial Setup';
UPDATE users SET bio = 'Senior Developer' WHERE username = 'dev1';
UPDATE projects SET budget = budget + 5000 WHERE project_name = 'Beta';
UPDATE project_tasks SET estimated_hours = 40 WHERE title = 'Design Docs';
INSERT INTO users (username, email) VALUES ('observer_1', 'obs1@org.com');
INSERT INTO projects (project_name) VALUES ('Delta');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Review');
UPDATE users SET login_attempts = 1 WHERE username = 'admin';
UPDATE users SET last_updated = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE projects SET version_number = 2 WHERE project_name = 'Alpha';
UPDATE project_tasks SET priority_level = 5 WHERE title = 'Review';
INSERT INTO users (username, email) VALUES ('observer_2', 'obs2@org.com');
INSERT INTO projects (project_name) VALUES ('Epsilon');
UPDATE projects SET is_public = TRUE WHERE project_name = 'Delta';
UPDATE projects SET category_code = 'B1' WHERE project_name = 'Beta';
UPDATE project_tasks SET task_type = 'Documentation' WHERE title = 'Design Docs';
INSERT INTO users (username, email) VALUES ('guest_1', 'guest@ext.com');
UPDATE users SET email = 'dev1_new@internal.org' WHERE username = 'dev1';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE project_name = 'Beta';
UPDATE project_tasks SET comments = 'Standard procedure' WHERE title = 'Initial Setup';
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Bug Fix 101');
UPDATE project_tasks SET actual_hours = 5 WHERE title = 'Bug Fix 101';
UPDATE projects SET status = 'on_hold' WHERE project_name = 'Gamma';
UPDATE users SET bio = 'Junior Member' WHERE username = 'guest_1';
UPDATE projects SET budget = 0 WHERE project_name = 'Delta';
UPDATE project_tasks SET completed = FALSE WHERE title = 'Review';
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 3, 'Viewer');
UPDATE users SET login_attempts = 0 WHERE username = 'admin';
UPDATE users SET last_updated = CURRENT_TIMESTAMP WHERE username = 'dev1';
UPDATE projects SET version_number = 3 WHERE project_name = 'Beta';
UPDATE project_tasks SET priority_level = 2 WHERE title = 'Design Docs';
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Validation');
UPDATE project_tasks SET actual_hours = 0 WHERE title = 'Validation';
UPDATE projects SET status = 'active' WHERE project_name = 'Delta';
UPDATE users SET bio = 'System Analyst' WHERE username = 'observer_1';
UPDATE projects SET repository_url = 'https://git.internal/alpha' WHERE project_name = 'Alpha';
UPDATE project_tasks SET task_type = 'Verification' WHERE title = 'Validation';
INSERT INTO users (username, email) VALUES ('manager_a', 'mgr_a@org.com');
UPDATE users SET email = 'mgr_a_fixed@org.com' WHERE username = 'manager_a';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '60 days' WHERE project_name = 'Epsilon';
UPDATE project_tasks SET comments = 'Need more resources' WHERE title = 'Design Docs';
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Stakeholder Meeting');
UPDATE project_tasks SET actual_hours = 2 WHERE title = 'Stakeholder Meeting';
UPDATE projects SET status = 'in_progress' WHERE project_name = 'Epsilon';
UPDATE users SET bio = 'Department Lead' WHERE username = 'manager_a';
UPDATE projects SET budget = 150000 WHERE project_name = 'Epsilon';
UPDATE project_tasks SET completed = TRUE WHERE title = 'Design Docs';
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 4, 'Viewer');
UPDATE users SET login_attempts = 0 WHERE username = 'dev1';
UPDATE users SET last_updated = CURRENT_TIMESTAMP WHERE username = 'observer_1';
UPDATE projects SET version_number = 1 WHERE project_name = 'Epsilon';
UPDATE project_tasks SET priority_level = 1 WHERE title = 'Stakeholder Meeting';
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Final Sign-off');
UPDATE project_tasks SET actual_hours = 0 WHERE title = 'Final Sign-off';
UPDATE projects SET status = 'planning' WHERE project_name = 'Delta';
UPDATE users SET bio = 'Guest User' WHERE username = 'guest_1';
UPDATE projects SET repository_url = 'https://git.internal/epsilon' WHERE project_name = 'Epsilon';
UPDATE project_tasks SET task_type = 'Management' WHERE title = 'Stakeholder Meeting'