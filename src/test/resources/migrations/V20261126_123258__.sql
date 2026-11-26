DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO users (username, email, department_id, bio) VALUES ('admin', 'admin@company.com', 1, 'System Administrator');
INSERT INTO users (username, email, department_id, bio) VALUES ('jdoe', 'jdoe@company.com', 1, 'Senior Engineer');
INSERT INTO projects (title, description, owner_id, status) VALUES ('Database Migration', 'Migrate to Postgres 16', 1, 'in-progress');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Setup schemas', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Index optimization', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Query tuning', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Backup verification', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Security audit', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Load testing', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Integration testing', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Documentation', 1);
INSERT INTO project_members (project_id, user_id, role, joined_at) VALUES (1, 1, 'Lead', '2023-10-01');
INSERT INTO project_members (project_id, user_id, role, joined_at) VALUES (1, 2, 'Developer', '2023-10-01');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
INSERT INTO users (username, email, department_id, bio) VALUES ('smit', 'smit@company.com', 2, 'Marketing Lead');
UPDATE departments SET manager_id = 1 WHERE name = 'Engineering';
UPDATE departments SET manager_id = 3 WHERE name = 'Marketing';
UPDATE projects SET progress_percentage = 10 WHERE title = 'Database Migration';
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Setup schemas';
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Backup verification';
UPDATE users SET bio = 'Updated Profile Information' WHERE username = 'jdoe';
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 3, 'Marketing Announcement', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 3, 'Budget Planning', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Review logs', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Refactor code', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Performance analysis', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Cache configuration', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 3, 'Client briefing', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Update docs', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Cleanup scripts', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 3, 'Resource allocation', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Final deployment', 5);
UPDATE project_tasks SET priority = priority + 1 WHERE priority < 5;
UPDATE projects SET status = 'active' WHERE status = 'in-progress';
UPDATE users SET is_active = FALSE WHERE username = 'deprecated_user';
UPDATE departments SET budget = budget * 1.05 WHERE name = 'Engineering';
UPDATE departments SET budget = budget * 1.02 WHERE name = 'Marketing';
UPDATE project_members SET role = 'Senior Developer' WHERE role = 'Developer';
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE is_completed = FALSE;
UPDATE project_tasks SET priority = 5 WHERE task_name = 'Final deployment';
UPDATE users SET bio = 'Still working here' WHERE is_active = TRUE;
UPDATE projects SET title = 'Database Migration Phase 1' WHERE title = 'Database Migration';
UPDATE project_tasks SET task_name = 'Pre-migration checks' WHERE task_name = 'Setup schemas';
INSERT INTO users (username, email, department_id, bio) VALUES ('dev_temp', 'temp@company.com', 1, 'Temporary');
UPDATE users SET is_active = FALSE WHERE username = 'dev_temp';
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Cleanup logs', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Database vacuum', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 3, 'User notification', 2);
UPDATE projects SET description = 'Main database migration effort' WHERE project_id = 1;
UPDATE project_tasks SET due_date = '2025-12-31' WHERE task_name = 'Final deployment';
UPDATE project_members SET joined_at = '2023-11-01' WHERE user_id = 3;
UPDATE departments SET location = 'Building C' WHERE name = 'Marketing';
UPDATE users SET email = 'jdoe.new@company.com' WHERE username = 'jdoe';
UPDATE projects SET owner_id = 2 WHERE owner_id = 1;
UPDATE project_tasks SET priority = 1 WHERE priority = 0;
UPDATE projects SET status = 'completed' WHERE status = 'archived';
UPDATE departments SET budget = 600000.00 WHERE name = 'Engineering';
UPDATE users SET bio = 'Engineering lead' WHERE username = 'admin';
UPDATE project_tasks SET is_completed = FALSE WHERE is_completed = TRUE AND priority < 2;
INSERT INTO users (username, email, department_id, bio) VALUES ('support', 'support@company.com', 1, 'Support');
UPDATE users SET phone_number = '555-0101' WHERE username = 'admin';
UPDATE users SET phone_number = '555-0102' WHERE username = 'jdoe';
UPDATE users SET address = '123 Main St' WHERE username = 'admin';
UPDATE users SET address = '456 Oak St' WHERE username = 'jdoe';
UPDATE projects SET priority_level = 3 WHERE status = 'active';
UPDATE projects SET progress_percentage = 25 WHERE status = 'active';
UPDATE departments SET manager_id = 2 WHERE name = 'Engineering';
UPDATE projects SET end_date = '2026-01-01' WHERE project_id = 1;
UPDATE project_tasks SET task_name = 'Post-migration cleanup' WHERE task_name = 'Cleanup scripts';
UPDATE project_tasks SET priority = 5 WHERE task_name = 'Post-migration cleanup';
INSERT INTO users (username, email, department_id, bio) VALUES ('intern', 'intern@company.com', 2, 'Intern');
UPDATE users SET is_active = TRUE WHERE username = 'intern';
UPDATE projects SET title = 'V2 Migration' WHERE project_id = 1;
UPDATE project_tasks SET task_name = 'Migration Review' WHERE task_name = 'Review logs';
UPDATE projects SET description = 'Upgrade to V2' WHERE project_id = 1;
UPDATE project_tasks SET due_date = '2026-06-01' WHERE task_name = 'Migration Review';
UPDATE users SET bio = 'Intern bio' WHERE username = 'intern';
UPDATE users SET email = 'intern.new@company.com' WHERE username = 'intern';
UPDATE projects SET status = 'active' WHERE status = 'planned';
UPDATE departments SET name = 'Corporate Engineering' WHERE name = 'Engineering';
UPDATE projects SET owner_id = 3 WHERE project_id = 1;
UPDATE users SET phone_number = '555-9999' WHERE username = 'support';
UPDATE project_members SET role = 'Lead Manager' WHERE user_id = 3;
UPDATE project_tasks SET is_completed = FALSE WHERE task_name = 'Database vacuum';
UPDATE projects SET progress_percentage = 30 WHERE project_id = 1;
UPDATE projects SET priority_level = 5 WHERE project_id = 1;
UPDATE users SET address = '789 Pine St' WHERE username = 'support';
UPDATE project_tasks SET due_date = '2025-05-05' WHERE task_name = 'Budget Planning';
UPDATE projects SET title = 'Migration Finalized' WHERE project_id = 1;
UPDATE project_tasks SET priority = 1 WHERE task_name = 'User notification';
UPDATE departments SET budget = 650000.00 WHERE name = 'Corporate Engineering';
UPDATE users SET bio = 'Support specialist' WHERE username = 'support';
UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE project_id = 1;
UPDATE users SET is_active = TRUE WHERE username = 'admin'