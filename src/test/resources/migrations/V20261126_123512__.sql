DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_user;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_bio TEXT,
    phone_number VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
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
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255),
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    is_urgent BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
INSERT INTO users (username, email, account_balance) VALUES ('admin', 'admin@sys.local', 9999.99);
INSERT INTO users (username, email, account_balance) VALUES ('dev_one', 'dev1@sys.local', 500.00);
INSERT INTO users (username, email, account_balance) VALUES ('dev_two', 'dev2@sys.local', 450.00);
INSERT INTO projects (owner_id, title, budget, status) VALUES (1, 'Alpha', 10000.00, 'active');
INSERT INTO projects (owner_id, title, budget, status) VALUES (1, 'Beta', 5000.00, 'pending');
INSERT INTO projects (owner_id, title, budget, status) VALUES (2, 'Gamma', 2000.00, 'active');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Support');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Setup DB', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 3, 'Write API', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (2, 2, 'Design UI', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (3, 3, 'Documentation', 2);
UPDATE users SET profile_bio = 'Senior System Administrator' WHERE username = 'admin';
UPDATE users SET profile_bio = 'Full Stack Developer' WHERE username = 'dev_one';
UPDATE users SET profile_bio = 'Junior Frontend Engineer' WHERE username = 'dev_two';
UPDATE projects SET description = 'Main infrastructure project' WHERE title = 'Alpha';
UPDATE projects SET description = 'Experimental research' WHERE title = 'Beta';
UPDATE projects SET description = 'Internal toolset' WHERE title = 'Gamma';
UPDATE project_tasks SET is_urgent = TRUE WHERE task_name = 'Setup DB';
UPDATE project_tasks SET is_urgent = TRUE WHERE task_name = 'Write API';
ALTER TABLE users ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN region VARCHAR(100) DEFAULT 'Global';
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
INSERT INTO users (username, email, account_balance, security_clearance) VALUES ('shadow', 'shadow@sys.local', 0, 5);
INSERT INTO projects (owner_id, title, budget, status, region) VALUES (4, 'Secret Delta', 100000.00, 'classified', 'US-East');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority_score) VALUES (4, 4, 'Covert Op', 100);
INSERT INTO users (username, email, account_balance) VALUES ('guest', 'guest@sys.local', 0.00);
INSERT INTO users (username, email, account_balance) VALUES ('bot_one', 'bot1@sys.local', 10.00);
INSERT INTO users (username, email, account_balance) VALUES ('bot_two', 'bot2@sys.local', 10.00);
INSERT INTO users (username, email, account_balance) VALUES ('auditor', 'audit@sys.local', 0.00);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 2, 'Reviewer');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (2, 1, 'Review PR', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (3, 1, 'Final Approval', 1);
UPDATE users SET is_active = FALSE WHERE username = 'guest';
UPDATE projects SET budget = 15000.00 WHERE title = 'Alpha';
UPDATE project_tasks SET estimated_hours = 12 WHERE task_name = 'Write API';
UPDATE project_tasks SET details = 'Deep dive into performance' WHERE task_name = 'Write API';
UPDATE projects SET status = 'completed' WHERE title = 'Gamma';
UPDATE users SET account_balance = account_balance + 50.00 WHERE username = 'dev_one';
UPDATE users SET account_balance = account_balance - 50.00 WHERE username = 'dev_two';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE project_tasks SET completed_at = CURRENT_TIMESTAMP WHERE task_name = 'Final Approval';
INSERT INTO project_members (project_id, user_id, role) VALUES (4, 1, 'Admin');
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20) DEFAULT 'medium';
INSERT INTO users (username, email, account_balance) VALUES ('external_user', 'ext@sys.local', 0.00);
INSERT INTO projects (owner_id, title, budget, status) VALUES (1, 'Consulting', 5000.00, 'active');
UPDATE users SET department = 'Engineering' WHERE username LIKE 'dev_%';
UPDATE users SET department = 'Management' WHERE username = 'admin';
UPDATE projects SET last_audit_date = CURRENT_TIMESTAMP WHERE status = 'active';
UPDATE project_tasks SET difficulty_level = 'high' WHERE task_name = 'Write API';
UPDATE project_tasks SET difficulty_level = 'low' WHERE task_name = 'Documentation';
UPDATE project_tasks SET priority_score = 50 WHERE project_id = 1;
UPDATE projects SET status = 'on-hold' WHERE title = 'Beta';
UPDATE users SET account_balance = 0.00 WHERE username = 'bot_one';
UPDATE users SET account_balance = 0.00 WHERE username = 'bot_two';
UPDATE users SET is_active = FALSE WHERE username = 'bot_one';
UPDATE users SET is_active = FALSE WHERE username = 'bot_two';
UPDATE project_tasks SET is_urgent = FALSE WHERE task_name = 'Documentation';
UPDATE project_tasks SET details = 'Standard procedure' WHERE task_name = 'Documentation';
UPDATE projects SET budget = budget * 1.1 WHERE status = 'active';
INSERT INTO users (username, email) VALUES ('intern', 'intern@sys.local');
UPDATE users SET department = 'Internship' WHERE username = 'intern';
UPDATE users SET profile_bio = 'Undergraduate Student' WHERE username = 'intern';
UPDATE projects SET description = 'Updated description' WHERE description IS NULL;
UPDATE projects SET region = 'EMEA' WHERE title = 'Beta';
UPDATE project_tasks SET estimated_hours = 0 WHERE project_id = 4;
UPDATE project_tasks SET assigned_to = 1 WHERE task_name = 'Covert Op';
ALTER TABLE users ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
UPDATE projects SET is_public = FALSE WHERE title = 'Secret Delta';
UPDATE users SET internal_rank = 10 WHERE username = 'admin';
UPDATE users SET internal_rank = 5 WHERE username = 'dev_one';
UPDATE users SET internal_rank = 2 WHERE username = 'dev_two';
UPDATE users SET internal_rank = 1 WHERE username = 'intern';
UPDATE project_members SET hours_logged = 40 WHERE role = 'Lead';
UPDATE project_members SET hours_logged = 20 WHERE role = 'Support';
UPDATE projects SET status = 'archived' WHERE title = 'Gamma';
UPDATE project_tasks SET task_name = 'Refactored DB Setup' WHERE task_name = 'Setup DB';
UPDATE project_tasks SET task_name = 'Finalized API Implementation' WHERE task_name = 'Write API';
UPDATE users SET email = 'dev1_new@sys.local' WHERE username = 'dev_one';
UPDATE users SET phone_number = '555-0101' WHERE username = 'admin';
UPDATE users SET phone_number = '555-0102' WHERE username = 'dev_one';
UPDATE users SET phone_number = '555-0103' WHERE username = 'dev_two';
UPDATE projects SET budget = 12000.00 WHERE title = 'Alpha'