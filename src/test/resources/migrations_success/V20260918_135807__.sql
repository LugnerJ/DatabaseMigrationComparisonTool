DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0,
    start_date DATE NOT NULL,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(user_id),
    description TEXT
);

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO migration_app_user;

ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(600);

INSERT INTO users (username, email, last_login) VALUES ('admin_user', 'admin@company.com', CURRENT_TIMESTAMP);
INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Alpha Project', 50000.00, '2024-01-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Initial Setup', 5, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Database Schema Design', 10, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'API Implementation', 8, 120);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Frontend Integration', 7, 100);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Testing Phase', 9, 60);

INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@company.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'developer');

UPDATE projects SET status = 'active' WHERE project_name = 'Alpha Project';
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Initial Setup';
UPDATE project_tasks SET assigned_to = 2 WHERE task_name = 'Database Schema Design';

DELETE FROM project_tasks WHERE priority = 1;

INSERT INTO users (username, email) VALUES ('project_manager', 'pm@company.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'manager');

UPDATE users SET account_status = 'premium' WHERE username = 'admin_user';

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Code Review', 6, 15);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Security Audit', 10, 30);

UPDATE projects SET budget = budget + 5000 WHERE project_name = 'Alpha Project';

INSERT INTO users (username, email) VALUES ('qa_tester', 'qa@company.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'qa');

UPDATE project_tasks SET description = 'Verify all endpoints' WHERE task_name = 'API Implementation';
UPDATE project_tasks SET description = 'Run unit tests' WHERE task_name = 'Testing Phase';

INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Beta Project', 25000.00, '2024-06-01', 1);

UPDATE project_tasks SET deadline = CURRENT_TIMESTAMP + INTERVAL '30 days' WHERE project_id = 1;

INSERT INTO users (username, email) VALUES ('guest_user', 'guest@example.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 5, 'viewer');

UPDATE users SET is_active = FALSE WHERE username = 'guest_user';

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Beta Design', 3, 50);

UPDATE projects SET status = 'planning' WHERE project_name = 'Beta Project';

INSERT INTO users (username, email) VALUES ('lead_dev', 'lead@company.com');
UPDATE project_members SET user_id = 6 WHERE role = 'developer' AND project_id = 1;

UPDATE project_tasks SET assigned_to = 6 WHERE assigned_to = 2;

UPDATE users SET username = 'super_admin' WHERE username = 'admin_user';

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Beta Backend', 8, 200);

UPDATE projects SET end_date = '2024-12-31' WHERE project_name = 'Alpha Project';

UPDATE users SET email = 'dev_lead@company.com' WHERE username = 'lead_dev';

UPDATE project_tasks SET priority = 1 WHERE priority < 1;

UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Database Schema Design';

INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Gamma Project', 10000.00, '2024-09-01', 3);

UPDATE project_tasks SET description = 'General cleanup' WHERE priority = 3;

UPDATE projects SET status = 'completed' WHERE project_name = 'Alpha Project' AND status = 'active';

UPDATE users SET account_status = 'legacy' WHERE username = 'super_admin';

UPDATE projects SET budget = 0 WHERE project_name = 'Gamma Project';

UPDATE project_tasks SET deadline = CURRENT_TIMESTAMP WHERE project_id = 2 AND task_name = 'Beta Design';

UPDATE users SET email = 'manager_new@company.com' WHERE username = 'project_manager';

UPDATE project_members SET role = 'lead' WHERE user_id = 6;

UPDATE project_tasks SET priority = 10 WHERE task_name = 'Security Audit';

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'qa_tester';

UPDATE projects SET start_date = '2024-05-01' WHERE project_name = 'Beta Project';

UPDATE project_tasks SET estimated_hours = estimated_hours + 10 WHERE task_name = 'Code Review';

UPDATE users SET is_active = TRUE WHERE username = 'guest_user';

UPDATE project_tasks SET is_completed = TRUE WHERE project_id = 2 AND priority = 3;

UPDATE projects SET status = 'in_progress' WHERE project_name = 'Beta Project';

UPDATE users SET username = 'main_qa' WHERE username = 'qa_tester';

UPDATE project_tasks SET description = 'Review pull requests' WHERE task_name = 'Code Review';

UPDATE projects SET budget = 12000 WHERE project_name = 'Gamma Project';

UPDATE project_tasks SET deadline = '2024-12-25' WHERE task_name = 'Beta Backend';

UPDATE users SET account_status = 'standard' WHERE username = 'main_qa';

UPDATE project_members SET role = 'consultant' WHERE user_id = 5;

UPDATE project_tasks SET assigned_to = 3 WHERE task_name = 'Beta Design';

UPDATE projects SET owner_id = 6 WHERE project_name = 'Beta Project';

UPDATE users SET email = 'main_qa@company.com' WHERE username = 'main_qa';

UPDATE project_tasks SET priority = 2 WHERE priority = 1;

UPDATE projects SET status = 'cancelled' WHERE project_name = 'Gamma Project';

UPDATE project_tasks SET is_completed = FALSE WHERE task_name = 'Testing Phase';

UPDATE users SET username = 'staff_one' WHERE username = 'dev_one';

UPDATE project_tasks SET estimated_hours = 50 WHERE task_name = 'Beta Backend';

UPDATE projects SET end_date = '2025-01-01' WHERE project_name = 'Beta Project';

UPDATE users SET is_active = TRUE WHERE username = 'staff_one';

UPDATE project_members SET role = 'manager' WHERE user_id = 3;

UPDATE project_tasks SET assigned_to = 6 WHERE task_name = 'Beta Backend';

UPDATE projects SET budget = 30000 WHERE project_name = 'Beta Project';

UPDATE users SET account_status = 'verified' WHERE username = 'staff_one';

UPDATE project_tasks SET description = 'Perform final load testing' WHERE task_name = 'Testing Phase';

UPDATE projects SET owner_id = 1 WHERE project_name = 'Alpha Project';

UPDATE project_tasks SET priority = 5 WHERE task_name = 'Beta Design';

UPDATE users SET email = 'staff_one_new@company.com' WHERE username = 'staff_one';

UPDATE project_members SET role = 'senior_dev' WHERE user_id = 6;

UPDATE project_tasks SET deadline = '2024-11-20' WHERE task_name = 'Security Audit';

UPDATE projects SET status = 'closed' WHERE project_name = 'Alpha Project';

UPDATE users SET last_login = '2024-01-01 00:00:00+00' WHERE username = 'super_admin';

UPDATE project_tasks SET estimated_hours = 25 WHERE task_name = 'Security Audit';

UPDATE projects SET start_date = '2024-06-15' WHERE project_name = 'Beta Project';

UPDATE users SET username = 'guest_two' WHERE username = 'guest_user';

UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Beta Backend';

UPDATE projects SET budget = 35000 WHERE project_name = 'Beta Project';

UPDATE users SET account_status = 'guest' WHERE username = 'guest_two';

UPDATE project_members SET joined_at = CURRENT_TIMESTAMP WHERE user_id = 5;

UPDATE project_tasks SET priority = 3 WHERE task_name = 'Testing Phase';

UPDATE projects SET owner_id = 3 WHERE project_name = 'Beta Project';

UPDATE users SET email = 'guest2@example.com' WHERE username = 'guest_two';

UPDATE project_tasks SET assigned_to = 4 WHERE task_name = 'Testing Phase';

UPDATE projects SET status = 'active' WHERE project_name = 'Beta Project';

UPDATE users SET is_active = TRUE WHERE username = 'guest_two';

UPDATE project_tasks SET description = 'Close ticket' WHERE task_name = 'Beta Backend';

UPDATE projects SET end_date = '2024-12-15' WHERE project_name = 'Beta Project';

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'guest_two';

UPDATE project_members SET role = 'tester' WHERE user_id = 4;

UPDATE project_tasks SET priority = 9 WHERE task_name = 'Testing Phase';

UPDATE projects SET budget = 40000 WHERE project_name = 'Beta Project';

UPDATE users SET username = 'guest_final' WHERE username = 'guest_two';

UPDATE project_tasks SET estimated_hours = 70 WHERE task_name = 'Testing Phase';

UPDATE projects SET status = 'on_hold' WHERE project_name = 'Beta Project';

UPDATE users SET email = 'guest_final@example.com' WHERE username = 'guest_final';

UPDATE project_tasks SET is_completed = FALSE WHERE task_name = 'Code Review';

UPDATE projects SET owner_id = 6 WHERE project_name = 'Beta Project';

UPDATE users SET account_status = 'guest' WHERE username = 'guest_final';

UPDATE project_members SET joined_at = CURRENT_TIMESTAMP WHERE user_id = 4;

UPDATE project_tasks SET priority = 4 WHERE task_name = 'Code Review';

UPDATE projects SET start_date = '2024-06-20' WHERE project_name = 'Beta Project';

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'guest_final';

UPDATE project_tasks SET assigned_to = 6 WHERE task_name = 'Code Review';

UPDATE projects SET budget = 45000 WHERE project_name = 'Beta Project';

UPDATE users SET is_active = TRUE WHERE username = 'guest_final';

UPDATE project_tasks SET description = 'Refactor legacy code' WHERE task_name = 'Code Review';

UPDATE projects SET status = 'active' WHERE project_name = 'Beta Project';

UPDATE users SET email = 'guest_final_upd@example.com' WHERE username = 'guest_final';

UPDATE project_tasks SET deadline = '2024-12-30' WHERE task_name = 'Code Review';

UPDATE projects SET end_date = '2024-12-30' WHERE project_name = 'Beta Project';

UPDATE users SET username = 'guest_v3' WHERE username = 'guest_final'