DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS read_only_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_user_id INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    member_id INTEGER REFERENCES team_members(id),
    allocation_percentage INTEGER,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE ROLE read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON users TO read_only_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('HR', 'HRM', 100000.00);
INSERT INTO users (username, email, dept_id) VALUES ('alice_eng', 'alice@company.com', 1);
INSERT INTO users (username, email, dept_id) VALUES ('bob_mkt', 'bob@company.com', 2);
INSERT INTO projects (title, description, start_date, status) VALUES ('Cloud Migration', 'Migrate servers to cloud', '2024-01-01', 'active');
INSERT INTO tasks (project_id, assigned_user_id, title, priority) VALUES (1, 1, 'Setup VPC', 1);
INSERT INTO tasks (project_id, assigned_user_id, title, priority) VALUES (1, 1, 'Configure Load Balancers', 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup started');
INSERT INTO team_members (user_id, project_id, role_name) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (project_id, member_id, allocation_percentage) VALUES (1, 1, 100);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, code, budget, manager_name) VALUES ('Finance', 'FIN', 300000.00, 'John Smith');
INSERT INTO users (username, email, dept_id, phone_number) VALUES ('charlie_fin', 'charlie@company.com', 4, '555-0101');
INSERT INTO projects (title, description, start_date, status, priority_level) VALUES ('Audit 2024', 'Internal Financial Audit', '2024-02-01', 'active', 3);
INSERT INTO tasks (project_id, assigned_user_id, title, priority, estimated_hours) VALUES (2, 2, 'Prepare docs', 1, 40);
INSERT INTO task_comments (task_id, user_id, comment_text, is_flagged) VALUES (3, 2, 'Urgent task', TRUE);
INSERT INTO team_members (user_id, project_id, role_name) VALUES (2, 2, 'Auditor');
INSERT INTO project_assignments (project_id, member_id, allocation_percentage, phase) VALUES (2, 2, 50, 'Planning');
UPDATE tasks SET actual_hours = 10 WHERE id = 1;
UPDATE projects SET status = 'completed' WHERE id = 1;
UPDATE users SET is_active = FALSE WHERE username = 'bob_mkt';
UPDATE departments SET budget = budget + 50000 WHERE code = 'ENG';
UPDATE projects SET priority_level = 2 WHERE title = 'Cloud Migration';
UPDATE tasks SET priority = 3 WHERE project_id = 2;
UPDATE task_comments SET comment_text = 'Updated status' WHERE id = 1;
UPDATE team_members SET role_name = 'Senior Lead' WHERE user_id = 1;
UPDATE project_assignments SET allocation_percentage = 80 WHERE phase = 'Planning';
UPDATE users SET phone_number = '555-9999' WHERE username = 'alice_eng';
GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO manager_role;
REVOKE ALL PRIVILEGES ON TABLE task_comments FROM read_only_user;
GRANT SELECT ON tasks TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
CREATE TABLE logs (log_id SERIAL PRIMARY KEY, action TEXT, log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO logs (action) VALUES ('System initialization complete');
INSERT INTO logs (action) VALUES ('Roles assigned');
INSERT INTO logs (action) VALUES ('Tables created');
INSERT INTO logs (action) VALUES ('Initial data seeded');
INSERT INTO logs (action) VALUES ('Permissions updated');
INSERT INTO logs (action) VALUES ('Alterations applied');
INSERT INTO logs (action) VALUES ('Database migration finalized');
INSERT INTO logs (action) VALUES ('Final check passed');
INSERT INTO logs (action) VALUES ('Clean up done');
INSERT INTO logs (action) VALUES ('Ready for deployment');