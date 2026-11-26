DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    employee_code INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(500),
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assigned_date DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
INSERT INTO users (username, email, department, employee_code) VALUES ('admin_user', 'admin@corp.com', 'IT', 1001);
INSERT INTO users (username, email, department, employee_code) VALUES ('analyst_one', 'analyst@corp.com', 'BI', 1002);
INSERT INTO projects (project_name, budget, start_date, status, priority_level) VALUES ('Alpha Infrastructure', 50000.00, '2023-01-01', 'ACTIVE', 1);
INSERT INTO projects (project_name, budget, start_date, status, priority_level) VALUES ('Beta Migration', 75000.00, '2023-02-01', 'PLANNED', 2);
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours) VALUES (1, 'Setup Server', 'Initial configuration of server environment', '2023-01-15', 40);
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours) VALUES (1, 'Network Security', 'Configure firewalls and ACLs', '2023-01-20', 20);
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours) VALUES (2, 'Data Cleaning', 'Normalize existing CSV exports', '2023-03-01', 80);
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours) VALUES (2, 'Schema Mapping', 'Map fields to new database structure', '2023-03-15', 60);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial server setup initiated.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Dependencies verified.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Starting data validation.');
INSERT INTO project_assignments (user_id, project_id, role_name, assigned_date) VALUES (1, 1, 'Lead', '2023-01-01');
INSERT INTO project_assignments (user_id, project_id, role_name, assigned_date) VALUES (2, 2, 'Analyst', '2023-02-01');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_url VARCHAR(1000);
UPDATE users SET internal_rank = 1 WHERE username = 'admin_user';
UPDATE projects SET region = 'North America' WHERE project_name = 'Alpha Infrastructure';
UPDATE tasks SET severity_level = 'HIGH' WHERE task_title = 'Setup Server';
UPDATE tasks SET severity_level = 'MEDIUM' WHERE task_title = 'Data Cleaning';
UPDATE task_comments SET is_read = TRUE WHERE comment_id = 1;
INSERT INTO users (username, email, department, employee_code) VALUES ('test_user_a', 'a@test.com', 'QA', 9001);
INSERT INTO users (username, email, department, employee_code) VALUES ('test_user_b', 'b@test.com', 'QA', 9002);
INSERT INTO projects (project_name, budget, start_date, status, priority_level, region) VALUES ('Gamma Research', 10000.00, '2023-06-01', 'ON_HOLD', 3, 'Europe');
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours, severity_level) VALUES (3, 'Literature Review', 'Study current research papers', '2023-07-01', 120, 'LOW');
INSERT INTO project_assignments (user_id, project_id, role_name, assigned_date) VALUES (3, 3, 'Researcher', '2023-06-01');
INSERT INTO task_comments (task_id, user_id, comment_text, is_read) VALUES (5, 3, 'Research phase initialized', TRUE);
UPDATE projects SET complexity_score = 5 WHERE project_name = 'Alpha Infrastructure';
UPDATE projects SET complexity_score = 8 WHERE project_name = 'Beta Migration';
UPDATE projects SET complexity_score = 3 WHERE project_name = 'Gamma Research';
UPDATE users SET phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE users SET phone_number = '555-0102' WHERE username = 'analyst_one';
UPDATE tasks SET description = description || ' (Urgent)' WHERE severity_level = 'HIGH';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Network security check completed successfully.');
INSERT INTO project_assignments (user_id, project_id, role_name, assigned_date) VALUES (4, 3, 'Observer', '2023-06-05');
UPDATE users SET internal_rank = 2 WHERE username = 'analyst_one';
UPDATE users SET internal_rank = 3 WHERE username = 'test_user_a';
UPDATE users SET internal_rank = 3 WHERE username = 'test_user_b';
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
UPDATE projects SET category = 'IT' WHERE project_id = 1;
UPDATE projects SET category = 'Data' WHERE project_id = 2;
UPDATE projects SET category = 'Science' WHERE project_id = 3;
INSERT INTO tasks (project_id, task_title, description, due_date, estimated_hours, severity_level) VALUES (1, 'Cleanup', 'Remove temporary files', '2023-01-30', 5, 'LOW');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 1, 'Cleaning up environment.');