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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP,
    bio TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    permissions_mask INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(500),
    details TEXT,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@example.com', 'System Administrator');
INSERT INTO projects (owner_id, name, budget, status) VALUES (1, 'Main Infrastructure', 50000.00, 'active');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Setup Database', 10.5);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Write Migrations', 20.0);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Configure Networking', 5.0);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Security Audit', 15.0);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Integration Tests', 8.5);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Deploy API', 4.0);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Documentation', 12.0);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Backup Strategy', 3.0);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Monitoring', 6.0);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Performance Tuning', 14.0);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_members_membership_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO service_app;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE projects ADD COLUMN configuration_settings TEXT;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN version_tag VARCHAR(50);
UPDATE users SET bio = 'Updated Biography' WHERE user_id = 1;
UPDATE projects SET status = 'in-progress' WHERE project_id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
INSERT INTO users (username, email, bio) VALUES ('dev1', 'dev1@example.com', 'Developer');
INSERT INTO users (username, email, bio) VALUES ('dev2', 'dev2@example.com', 'Developer');
INSERT INTO users (username, email, bio) VALUES ('qa1', 'qa1@example.com', 'QA Specialist');
INSERT INTO users (username, email, bio) VALUES ('manager1', 'mgr1@example.com', 'Manager');
INSERT INTO projects (owner_id, name, budget, status) VALUES (2, 'Frontend Portal', 25000.00, 'planning');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Owner');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 5, 'Manager');
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 3, 'Design UI', 40.0);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 3, 'Implement Auth', 20.0);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 3, 'API Integration', 30.0);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 3, 'State Management', 25.0);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 3, 'Localization', 15.0);
UPDATE projects SET description = 'Build the next gen portal' WHERE project_id = 2;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
UPDATE project_tasks SET review_status = 'pending' WHERE project_id = 2;
INSERT INTO users (username, email, bio) VALUES ('guest', 'guest@example.com', 'Visitor');
INSERT INTO projects (owner_id, name, budget, status) VALUES (6, 'Public Research', 1000.00, 'open');
UPDATE projects SET status = 'archived' WHERE project_id = 1;
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 4, 'Unit Tests', 10.0);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 4, 'Regression Tests', 15.0);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 4, 'UI Automation', 20.0);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 4, 'Load Testing', 25.0);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 4, 'Security Testing', 30.0);
UPDATE users SET active = FALSE WHERE username = 'guest';
UPDATE users SET account_balance = 1000.00 WHERE user_id = 1;
UPDATE users SET account_balance = 500.00 WHERE user_id = 2;
UPDATE users SET account_balance = 500.00 WHERE user_id = 3;
UPDATE users SET account_balance = 500.00 WHERE user_id = 4;
UPDATE users SET account_balance = 500.00 WHERE user_id = 5;
UPDATE project_tasks SET severity_level = 'high' WHERE task_id = 1;
UPDATE project_tasks SET severity_level = 'medium' WHERE task_id = 2;
UPDATE project_tasks SET severity_level = 'low' WHERE task_id = 3;
UPDATE project_tasks SET severity_level = 'critical' WHERE task_id = 4;
UPDATE project_tasks SET severity_level = 'medium' WHERE task_id = 5;
UPDATE project_tasks SET severity_level = 'low' WHERE task_id = 6;
UPDATE project_tasks SET severity_level = 'medium' WHERE task_id = 7;
UPDATE project_tasks SET severity_level = 'high' WHERE task_id = 8;
UPDATE project_tasks SET severity_level = 'medium' WHERE task_id = 9;
UPDATE project_tasks SET severity_level = 'low' WHERE task_id = 10;
UPDATE project_tasks SET severity_level = 'medium' WHERE task_id = 11;
UPDATE project_tasks SET severity_level = 'high' WHERE task_id = 12;
UPDATE project_tasks SET severity_level = 'low' WHERE task_id = 13;
UPDATE project_tasks SET severity_level = 'medium' WHERE task_id = 14;
UPDATE project_tasks SET severity_level = 'critical' WHERE task_id = 15;
UPDATE project_tasks SET severity_level = 'low' WHERE task_id = 16;
UPDATE project_tasks SET severity_level = 'medium' WHERE task_id = 17;
UPDATE project_tasks SET severity_level = 'high' WHERE task_id = 18;
UPDATE project_tasks SET severity_level = 'medium' WHERE task_id = 19;
UPDATE project_tasks SET severity_level = 'low' WHERE task_id = 20;
UPDATE project_tasks SET severity_level = 'high' WHERE task_id = 21;
UPDATE project_tasks SET severity_level = 'critical' WHERE task_id = 22;
UPDATE project_tasks SET severity_level = 'medium' WHERE task_id = 23;
UPDATE project_tasks SET severity_level = 'low' WHERE task_id = 24;
UPDATE project_tasks SET severity_level = 'high' WHERE task_id = 25;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE users ADD COLUMN security_answer VARCHAR(255);
UPDATE users SET security_question = 'Pet name', security_answer = 'Buddy' WHERE user_id = 1;
UPDATE projects SET tags = 'infrastructure,database' WHERE project_id = 1;
UPDATE projects SET tags = 'frontend,portal' WHERE project_id = 2;
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 5, 'Admin');
UPDATE project_members SET permissions_mask = 1 WHERE user_id = 1;
UPDATE project_members SET permissions_mask = 7 WHERE user_id = 5;
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Maintenance Plan', 5.0);
UPDATE project_tasks SET assigned_to = 5 WHERE task_id = 26;
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Final Review', 2.0);
UPDATE project_tasks SET assigned_to = 5 WHERE task_id = 27;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 27;