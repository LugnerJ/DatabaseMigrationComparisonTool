DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS system_analyst;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
    office_location VARCHAR(150)
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INT REFERENCES users(user_id),
    start_date DATE NOT NULL,
    deadline DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority_level INT,
    progress_percentage INT DEFAULT 0
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_name VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    task_title VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    estimated_hours INT DEFAULT 0,
    due_date DATE,
    complexity_score INT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN DEFAULT FALSE,
    edit_count INT DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO system_analyst;
GRANT SELECT ON users TO system_analyst;
GRANT SELECT ON projects TO system_analyst;
GRANT SELECT ON project_members TO system_analyst;
GRANT SELECT ON tasks TO system_analyst;
GRANT SELECT ON task_comments TO system_analyst;
GRANT SELECT ON project_assignments TO system_analyst;
INSERT INTO departments (dept_name, budget_allocation, office_location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_name, budget_allocation, office_location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO users (username, email, dept_id, bio) VALUES ('admin_user', 'admin@company.com', 1, 'Chief System Administrator');
INSERT INTO users (username, email, dept_id, bio) VALUES ('pm_user', 'pm@company.com', 1, 'Senior Project Manager');
INSERT INTO projects (project_name, owner_id, start_date, status, progress_percentage) VALUES ('Migration V1', 1, '2023-01-01', 'active', 25);
INSERT INTO tasks (project_id, assigned_to, task_title, priority, estimated_hours) VALUES (1, 2, 'Database Design', 1, 40);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Initial planning complete');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO users (username, email, dept_id, bio) VALUES ('test_user_01', 't1@company.com', 2, 'Test User');
INSERT INTO users (username, email, dept_id, bio) VALUES ('test_user_02', 't2@company.com', 2, 'Test User');
INSERT INTO users (username, email, dept_id, bio) VALUES ('test_user_03', 't3@company.com', 2, 'Test User');
INSERT INTO users (username, email, dept_id, bio) VALUES ('test_user_04', 't4@company.com', 2, 'Test User');
INSERT INTO projects (project_name, owner_id, start_date, status) VALUES ('Project Alpha', 1, '2023-02-01', 'pending');
INSERT INTO projects (project_name, owner_id, start_date, status) VALUES ('Project Beta', 1, '2023-03-01', 'pending');
INSERT INTO projects (project_name, owner_id, start_date, status) VALUES ('Project Gamma', 1, '2023-04-01', 'pending');
INSERT INTO tasks (project_id, task_title, priority) VALUES (2, 'Setup repo', 2);
INSERT INTO tasks (project_id, task_title, priority) VALUES (2, 'Configure CI', 2);
INSERT INTO tasks (project_id, task_title, priority) VALUES (3, 'API Docs', 3);
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Waiting for manager approval');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 1, 'Documentation looks good');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Second comment');
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 3);
INSERT INTO project_assignments (project_id, user_id) VALUES (3, 4);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 3, 'Junior Dev');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 4, 'Designer');
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET progress_percentage = 30 WHERE status = 'active';
UPDATE tasks SET complexity_score = 5 WHERE priority = 1;
UPDATE task_comments SET is_flagged = TRUE WHERE content LIKE '%urgent%';
UPDATE departments SET budget_allocation = budget_allocation * 1.05 WHERE dept_name = 'Engineering';