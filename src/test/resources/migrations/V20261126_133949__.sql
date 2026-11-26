DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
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
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(id),
    deadline TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON users TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO users (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO projects (name, description, start_date, manager_id) VALUES ('Alpha', 'System Migration', '2023-01-01', 1);
INSERT INTO tasks (project_id, title, status, priority, assigned_to) VALUES (1, 'Setup DB', 'Open', 1, 2);
INSERT INTO tasks (project_id, title, status, priority, assigned_to) VALUES (1, 'Configure Server', 'In Progress', 2, 2);
INSERT INTO tasks (project_id, title, status, priority, assigned_to) VALUES (1, 'Documentation', 'Pending', 3, 1);
INSERT INTO tasks (project_id, title, status, priority, assigned_to) VALUES (1, 'Unit Testing', 'Open', 1, 2);
INSERT INTO tasks (project_id, title, status, priority, assigned_to) VALUES (1, 'Integration', 'Open', 2, 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup required');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Work started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Still configuring');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE team_members ADD COLUMN availability_percentage INTEGER DEFAULT 100;
INSERT INTO departments (name, code, budget, office_location) VALUES ('HR', 'HRD', 100000.00, 'Building A');
INSERT INTO departments (name, code, budget, office_location) VALUES ('Sales', 'SLS', 300000.00, 'Building B');
INSERT INTO departments (name, code, budget, office_location) VALUES ('Support', 'SPT', 150000.00, 'Building C');
INSERT INTO users (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('dave', 'dave@company.com', 3);
INSERT INTO projects (name, description, start_date, manager_id, priority_level) VALUES ('Beta', 'App Rebranding', '2023-06-01', 1, 2);
INSERT INTO projects (name, description, start_date, manager_id, priority_level) VALUES ('Gamma', 'User Training', '2023-09-01', 2, 3);
INSERT INTO tasks (project_id, title, status, priority, assigned_to, estimated_hours) VALUES (2, 'Design Logo', 'Open', 2, 3, 10.5);
INSERT INTO tasks (project_id, title, status, priority, assigned_to, estimated_hours) VALUES (2, 'Copywriting', 'Open', 1, 3, 5.0);
INSERT INTO tasks (project_id, title, status, priority, assigned_to, estimated_hours) VALUES (3, 'Create Slides', 'Open', 2, 4, 8.0);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Design approved');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 3, 'Draft submitted');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 4, 'Ready to review');
UPDATE tasks SET status = 'Completed' WHERE id = 1;
UPDATE projects SET priority_level = 5 WHERE id = 1;
UPDATE users SET is_active = FALSE WHERE username = 'bob';
UPDATE departments SET budget = budget + 10000 WHERE code = 'ENG';
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_confidential = TRUE WHERE name = 'Alpha';
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_type VARCHAR(20);
UPDATE task_comments SET reaction_type = 'thumbs_up' WHERE id = 1;
UPDATE task_comments SET reaction_type = 'smile' WHERE id = 2;
INSERT INTO team_members (user_id, role, availability_percentage) VALUES (1, 'Manager', 100);
INSERT INTO team_members (user_id, role, availability_percentage) VALUES (2, 'Lead Dev', 80);
INSERT INTO team_members (user_id, role, availability_percentage) VALUES (3, 'Designer', 90);
INSERT INTO team_members (user_id, role, availability_percentage) VALUES (4, 'Trainer', 100);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 3);
INSERT INTO project_assignments (project_id, user_id) VALUES (3, 4);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
DELETE FROM task_comments WHERE id = 1;
DELETE FROM project_assignments WHERE id = 1;
UPDATE tasks SET status = 'Cancelled' WHERE title = 'Documentation';
UPDATE users SET phone_number = '555-0101' WHERE username = 'alice';
UPDATE users SET phone_number = '555-0102' WHERE username = 'bob';
UPDATE users SET phone_number = '555-0103' WHERE username = 'charlie';
UPDATE users SET phone_number = '555-0104' WHERE username = 'dave';
ALTER TABLE tasks RENAME COLUMN deadline TO finish_by;
ALTER TABLE projects RENAME COLUMN description TO details;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE users RENAME TO system_users;
ALTER TABLE system_users RENAME COLUMN username TO login_name;
ALTER TABLE system_users RENAME TO users;
ALTER TABLE departments RENAME COLUMN dept_name TO name;
ALTER TABLE tasks RENAME COLUMN finish_by TO deadline;
ALTER TABLE projects RENAME COLUMN details TO description;