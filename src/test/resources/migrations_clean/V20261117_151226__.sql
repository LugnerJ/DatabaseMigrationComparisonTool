DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'viewer',
    department VARCHAR(100),
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    owner_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_level VARCHAR(50) DEFAULT 'read'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    task_status VARCHAR(50) DEFAULT 'open',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    progress_percentage INTEGER DEFAULT 0,
    is_milestone BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager_user;
GRANT SELECT ON TABLE users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO developer_user;
INSERT INTO users (username, email, role, department) VALUES ('admin_user', 'admin@org.com', 'admin', 'IT');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Alpha', 'Initial migration project', 50000.00, 'in_progress');
INSERT INTO project_tasks (project_id, task_name, description, task_status) VALUES (1, 'Database Setup', 'Initialize PostgreSQL schemas', 'open');
INSERT INTO users (username, email) SELECT 'user_' || i, 'user_' || i || '@test.com' FROM generate_series(1, 20) AS i;
INSERT INTO projects (project_name, description) SELECT 'Project_' || i, 'Description for project ' || i FROM generate_series(1, 10) AS i;
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) SELECT 1, 'Task_' || i, 'Subtask content ' || i, (i * 2) FROM generate_series(1, 30) AS i;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
INSERT INTO users (username, email) VALUES ('temp_user1', 't1@test.com');
INSERT INTO users (username, email) VALUES ('temp_user2', 't2@test.com');
INSERT INTO users (username, email) VALUES ('temp_user3', 't3@test.com');
INSERT INTO users (username, email) VALUES ('temp_user4', 't4@test.com');
INSERT INTO users (username, email) VALUES ('temp_user5', 't5@test.com');
INSERT INTO users (username, email) VALUES ('temp_user6', 't6@test.com');
INSERT INTO users (username, email) VALUES ('temp_user7', 't7@test.com');
INSERT INTO users (username, email) VALUES ('temp_user8', 't8@test.com');
INSERT INTO users (username, email) VALUES ('temp_user9', 't9@test.com');
INSERT INTO users (username, email) VALUES ('temp_user10', 't10@test.com');
INSERT INTO project_members (project_id, user_id) SELECT 1, user_id FROM users WHERE user_id < 10;
UPDATE project_tasks SET task_status = 'completed' WHERE task_id % 5 = 0;
UPDATE projects SET status = 'completed' WHERE project_id < 3;
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Cleanup', 'Archiving old logs');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Security Audit', 'Checking access roles');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Optimization', 'Indexing large tables');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Backup', 'Full DB dump');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Testing', 'Load testing');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Integration', 'API endpoint update');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Deploy', 'Production rollout');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Monitoring', 'Setup Prometheus');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Documentation', 'Updating Wiki');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Refactoring', 'Cleaning legacy code');
INSERT INTO users (username, email) SELECT 'filler_' || i, 'filler_' || i || '@db.local' FROM generate_series(1, 20) AS i;
INSERT INTO projects (project_name) SELECT 'Extra_' || i FROM generate_series(1, 5) AS i;
INSERT INTO project_tasks (project_id, task_name) SELECT 1, 'Additional_' || i FROM generate_series(1, 10) AS i;
UPDATE project_tasks SET description = 'Auto-generated task item ' || task_id WHERE description IS NULL;
UPDATE projects SET budget = 1000.00 WHERE budget IS NULL;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE is_active = TRUE;
INSERT INTO project_members (project_id, user_id, permission_level) SELECT 2, user_id, 'write' FROM users WHERE user_id > 15;
UPDATE project_tasks SET tags = 'urgent' WHERE priority_level > 5;
UPDATE users SET failed_attempts = 1 WHERE username LIKE 'user_1%';
UPDATE projects SET client_name = 'ACME Corp' WHERE project_id = 1;
UPDATE projects SET client_name = 'Globex' WHERE project_id = 2;
UPDATE projects SET client_name = 'Soylent' WHERE project_id = 3;
INSERT INTO project_tasks (project_id, task_name, description) VALUES (2, 'Task_A', 'Detailed investigation');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (2, 'Task_B', 'Reporting phase');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Task_C', 'Client meeting');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Task_D', 'Budget review');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (4, 'Task_E', 'Vendor screening');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (4, 'Task_F', 'Contract review');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (5, 'Task_G', 'Procurement');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (5, 'Task_H', 'Logistics coordination');
UPDATE users SET department = 'Management' WHERE user_id < 5;
UPDATE users SET department = 'Engineering' WHERE user_id >= 5 AND user_id < 15;
UPDATE users SET department = 'Sales' WHERE user_id >= 15;
UPDATE projects SET priority = 5 WHERE status = 'in_progress';
UPDATE project_tasks SET estimated_hours = 8 WHERE estimated_hours IS NULL;
INSERT INTO project_members (project_id, user_id) VALUES (5, 1);
INSERT INTO project_members (project_id, user_id) VALUES (5, 2);
INSERT INTO project_members (project_id, user_id) VALUES (5, 3);
UPDATE project_tasks SET actual_hours = estimated_hours WHERE task_status = 'completed';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE status = 'in_progress';
UPDATE projects SET start_date = CURRENT_DATE - INTERVAL '10 days' WHERE status = 'in_progress';
UPDATE users SET is_active = FALSE WHERE username = 'temp_user1';
UPDATE users SET is_active = FALSE WHERE username = 'temp_user2';
UPDATE users SET is_active = FALSE WHERE username = 'temp_user3';
UPDATE users SET is_active = FALSE WHERE username = 'temp_user4';
UPDATE users SET is_active = FALSE WHERE username = 'temp_user5';
INSERT INTO project_tasks (project_id, task_name, description) SELECT project_id, 'Deep Cleaning', 'Sanitize data' FROM projects WHERE project_id < 3;
UPDATE project_tasks SET tags = 'internal' WHERE tags IS NULL;
UPDATE projects SET currency_code = 'USD' WHERE currency_code IS NULL;
UPDATE users SET last_login = CURRENT_TIMESTAMP - INTERVAL '1 day' WHERE user_id > 20;
UPDATE project_tasks SET priority_level = 1 WHERE priority_level IS NULL;
UPDATE users SET failed_attempts = 0 WHERE failed_attempts > 0;
INSERT INTO project_members (project_id, user_id, permission_level) SELECT 1, user_id, 'admin' FROM users WHERE username = 'admin_user';
UPDATE project_tasks SET progress_percentage = 100 WHERE task_status = 'completed';
UPDATE project_tasks SET progress_percentage = 50 WHERE task_status = 'open' AND task_id < 20;
UPDATE projects SET description = 'Updated description' WHERE project_id = 1;
UPDATE projects SET description = 'Secondary phase' WHERE project_id = 2;
UPDATE users SET address = '123 Main St' WHERE user_id < 10;
UPDATE users SET address = '456 Side St' WHERE user_id >= 10;
UPDATE projects SET priority = 10 WHERE project_name LIKE 'Project%';
UPDATE project_tasks SET is_milestone = TRUE WHERE task_name LIKE 'Deploy%';
UPDATE project_tasks SET is_milestone = TRUE WHERE task_name LIKE 'Database%';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '60 days' WHERE project_id = 5;
UPDATE users SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE users SET phone_number = '555-0102' WHERE user_id = 2;
UPDATE users SET phone_number = '555-0103' WHERE user_id = 3;
UPDATE users SET phone_number = '555-0104' WHERE user_id = 4;
UPDATE users SET phone_number = '555-0105' WHERE user_id = 5;
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE due_date IS NULL;
UPDATE projects SET status = 'in_progress' WHERE status = 'planned' AND project_id < 10;
UPDATE users SET role = 'manager' WHERE department = 'Management';
UPDATE users SET role = 'developer' WHERE department = 'Engineering';
UPDATE users SET role = 'sales' WHERE department = 'Sales';
UPDATE users SET role = 'admin' WHERE username = 'admin_user';
UPDATE project_members SET permission_level = 'write' WHERE permission_level = 'read' AND user_id % 2 = 0;
UPDATE project_members SET permission_level = 'admin' WHERE user_id = 1;
INSERT INTO projects (project_name) VALUES ('Ghost Project');
DELETE FROM projects WHERE project_name = 'Ghost Project';