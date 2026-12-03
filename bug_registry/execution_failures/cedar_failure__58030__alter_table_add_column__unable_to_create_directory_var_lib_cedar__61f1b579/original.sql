DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'user'
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INT REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_level INT DEFAULT 1
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    priority INT DEFAULT 1,
    progress INT DEFAULT 0
);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_score FLOAT;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE project_tasks ADD COLUMN estimated_hours FLOAT;
ALTER TABLE project_tasks ADD COLUMN actual_hours FLOAT;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
INSERT INTO users (username, email, role, bio) VALUES ('admin_user', 'admin@company.com', 'admin', 'System Administrator');
INSERT INTO users (username, email, role, bio) VALUES ('read_user', 'guest@company.com', 'guest', 'Guest User');
INSERT INTO projects (name, description, owner_id, budget, start_date, status, priority_score) VALUES ('Alpha Project', 'Core development project', 1, 50000.00, '2023-01-01', 'active', 9.5);
INSERT INTO projects (name, description, owner_id, budget, start_date, status, priority_score) VALUES ('Beta Project', 'Research and design', 1, 25000.00, '2023-06-01', 'planned', 7.2);
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (1, 1, 10);
INSERT INTO project_tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 1, 'Database Migration', 'Setup the migration scripts', '2023-12-31', 40.0);
INSERT INTO project_tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 1, 'API Design', 'Define endpoints', '2023-11-30', 20.0);
INSERT INTO project_tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (2, 1, 'Initial Research', 'Literature review', '2024-01-15', 10.0);
INSERT INTO project_tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (2, 1, 'Draft Report', 'Write initial findings', '2024-02-01', 15.0);
UPDATE project_tasks SET progress = 50 WHERE id = 1;
UPDATE project_tasks SET progress = 100, is_completed = TRUE WHERE id = 2;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET tags = ARRAY['urgent', 'core'] WHERE id = 1;
UPDATE projects SET tags = ARRAY['research'] WHERE id = 2;
INSERT INTO users (username, email, role) VALUES ('dev_user_1', 'dev1@company.com', 'user');
INSERT INTO users (username, email, role) VALUES ('dev_user_2', 'dev2@company.com', 'user');
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (1, 3, 5);
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (1, 4, 5);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 3, 'Refactor Auth', 30.0);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 4, 'Write Tests', 25.0);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INT;
UPDATE project_tasks SET complexity_rating = 5 WHERE progress < 50;
UPDATE project_tasks SET complexity_rating = 3 WHERE progress >= 50;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
UPDATE projects SET internal_code = 'P-001' WHERE id = 1;
UPDATE projects SET internal_code = 'P-002' WHERE id = 2;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255)[];
UPDATE project_tasks SET labels = ARRAY['backend'] WHERE assigned_to = 3;
UPDATE project_tasks SET labels = ARRAY['testing'] WHERE assigned_to = 4;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
UPDATE users SET department = 'Engineering' WHERE role = 'user';
UPDATE users SET department = 'IT' WHERE role = 'admin';
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
UPDATE projects SET region = 'Global' WHERE id = 1;
UPDATE projects SET region = 'EMEA' WHERE id = 2;
ALTER TABLE project_members ADD COLUMN role_description VARCHAR(100);
UPDATE project_members SET role_description = 'Lead Developer' WHERE user_id = 3;
UPDATE project_members SET role_description = 'QA Engineer' WHERE user_id = 4;
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
UPDATE project_tasks SET feedback = 'Good work on initial setup' WHERE id = 1;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_blocked = TRUE WHERE title = 'Refactor Auth';
ALTER TABLE projects ADD COLUMN currency CHAR(3);
UPDATE projects SET currency = 'USD' WHERE id = 1;
UPDATE projects SET currency = 'EUR' WHERE id = 2;
ALTER TABLE users ADD COLUMN language_pref VARCHAR(10);
UPDATE users SET language_pref = 'en-US' WHERE username = 'admin_user';
UPDATE users SET language_pref = 'en-GB' WHERE username = 'read_user';
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;