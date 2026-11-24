DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(12, 2) DEFAULT 0,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO users (username, email, role_level) VALUES ('admin_user', 'admin@corp.com', 10);
INSERT INTO users (username, email, role_level) VALUES ('dev_lead', 'lead@corp.com', 5);
INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Alpha System', 50000.00, '2023-01-01', 1);
INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Beta Integration', 75000.00, '2023-02-01', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Setup DB', 'Initialize primary schemas', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'API Design', 'Define endpoints for service', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Auth Module', 'Implement OAuth2 flow', 3);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 2);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Initial migration completed.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Still working on the route definitions.');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE tasks SET estimated_hours = 8 WHERE priority = 1;
UPDATE tasks SET estimated_hours = 24 WHERE priority = 2;
UPDATE tasks SET estimated_hours = 40 WHERE priority = 3;
UPDATE projects SET status_code = 'OPEN' WHERE project_name = 'Alpha System';
UPDATE projects SET status_code = 'PLANNED' WHERE project_name = 'Beta Integration';
INSERT INTO users (username, email, role_level) VALUES ('qa_tester', 'qa@corp.com', 2);
INSERT INTO users (username, email, role_level) VALUES ('dev_junior', 'junior@corp.com', 1);
INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Gamma Research', 10000.00, '2023-03-01', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (3, 'Research spikes', 'Analyze vendor tools', 1);
INSERT INTO project_assignments (project_id, user_id) VALUES (3, 3);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 3, 'Spike research ongoing.');
ALTER TABLE tasks ADD COLUMN assignee_id INTEGER REFERENCES users(user_id);
UPDATE tasks SET assignee_id = 2 WHERE title = 'Setup DB';
UPDATE tasks SET assignee_id = 2 WHERE title = 'API Design';
UPDATE tasks SET assignee_id = 1 WHERE title = 'Auth Module';
INSERT INTO users (username, email, role_level) VALUES ('contractor_a', 'cont_a@corp.com', 1);
INSERT INTO users (username, email, role_level) VALUES ('contractor_b', 'cont_b@corp.com', 1);
INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Delta Migration', 25000.00, '2023-04-01', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (4, 'Cleanup legacy', 'Remove dead code', 1);
INSERT INTO project_assignments (project_id, user_id) VALUES (4, 4);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (4, 4, 'Legacy cleanup starting next week.');
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE users ADD COLUMN department VARCHAR(100);
UPDATE users SET department = 'Engineering' WHERE role_level >= 2;
UPDATE users SET department = 'General' WHERE role_level < 2;
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Refactor CSS', 'Clean up style sheets', 1);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (5, 2, 'Refactoring phase 1 started.');
INSERT INTO users (username, email, role_level) VALUES ('hr_support', 'hr@corp.com', 3);
INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Internal HR Portal', 15000.00, '2023-05-01', 5);
INSERT INTO tasks (project_id, title, description, priority) VALUES (5, 'Form validation', 'Ensure inputs are sanitary', 2);
INSERT INTO project_assignments (project_id, user_id) VALUES (5, 5);
UPDATE tasks SET status = 'in_progress' WHERE title = 'Setup DB';
UPDATE tasks SET status = 'completed' WHERE title = 'API Design';
UPDATE users SET is_active = FALSE WHERE username = 'contractor_a';
UPDATE users SET is_active = FALSE WHERE username = 'contractor_b';
INSERT INTO users (username, email, role_level) VALUES ('infra_team', 'infra@corp.com', 4);
INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Cloud Migration', 200000.00, '2023-06-01', 6);
INSERT INTO tasks (project_id, title, description, priority) VALUES (6, 'Cloud setup', 'Provision AWS account', 1);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (6, 6, 'Environment setup begun.');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
UPDATE users SET phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE users SET phone_number = '555-0102' WHERE username = 'dev_lead';
UPDATE users SET phone_number = '555-0103' WHERE username = 'qa_tester';
UPDATE users SET phone_number = '555-0104' WHERE username = 'dev_junior';
UPDATE users SET phone_number = '555-0105' WHERE username = 'hr_support';
UPDATE users SET phone_number = '555-0106' WHERE username = 'infra_team';
INSERT INTO tasks (project_id, title, description, priority) VALUES (6, 'IaC implementation', 'Terraform scripts', 2);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (7, 6, 'Infrastructure as Code initialized.');
ALTER TABLE tasks ALTER COLUMN description SET DATA TYPE VARCHAR(1024);
INSERT INTO users (username, email, role_level) VALUES ('security_audit', 'sec@corp.com', 8);
INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Security Audit', 5000.00, '2023-07-01', 7);
INSERT INTO tasks (project_id, title, description, priority) VALUES (7, 'Penetration test', 'External audit scope', 1);
INSERT INTO project_assignments (project_id, user_id) VALUES (7, 7);
UPDATE projects SET budget = budget + 5000 WHERE project_name = 'Alpha System';
UPDATE projects SET budget = budget - 2000 WHERE project_name = 'Beta Integration';
UPDATE tasks SET status = 'in_progress' WHERE status = 'new';
INSERT INTO users (username, email, role_level) VALUES ('intern_a', 'intern_a@corp.com', 0);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Documentation', 'Update README', 0);
UPDATE tasks SET assignee_id = 8 WHERE title = 'Documentation';
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (8, 8, 'Intern starting document overhaul.');
COMMIT;