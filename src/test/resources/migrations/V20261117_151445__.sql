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
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (name, description, budget, status) VALUES ('Alpha', 'Project Alpha', 10000.00, 'in-progress');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initialize database', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting migration');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO users (username, email) VALUES ('dev1', 'dev1@example.com');
INSERT INTO projects (name, description, budget, status) VALUES ('Beta', 'Project Beta', 5000.00, 'planning');
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Setup environment', 2);
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Ready to work');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 2, 'Developer');
INSERT INTO users (username, email) VALUES ('dev2', 'dev2@example.com');
INSERT INTO projects (name, description, budget, status) VALUES ('Gamma', 'Project Gamma', 25000.00, 'pending');
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Architecture design', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'Initial review');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (3, 2, 'Architect');
INSERT INTO users (username, email) VALUES ('tester', 'tester@example.com');
INSERT INTO projects (name, description, budget, status) VALUES ('Delta', 'Project Delta', 15000.00, 'planning');
INSERT INTO tasks (project_id, title, priority) VALUES (4, 'Unit tests', 3);
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 1, 'Need tests');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (4, 1, 'QA');
INSERT INTO users (username, email) VALUES ('analyst', 'analyst@example.com');
INSERT INTO projects (name, description, budget, status) VALUES ('Epsilon', 'Project Epsilon', 8000.00, 'active');
INSERT INTO tasks (project_id, title, priority) VALUES (5, 'Requirements', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 1, 'Writing specs');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (5, 1, 'Analyst');
INSERT INTO users (username, email) VALUES ('manager', 'manager@example.com');
INSERT INTO projects (name, description, budget, status) VALUES ('Zeta', 'Project Zeta', 12000.00, 'active');
INSERT INTO tasks (project_id, title, priority) VALUES (6, 'Team meeting', 2);
INSERT INTO task_comments (task_id, author_id, content) VALUES (6, 1, 'Weekly checkin');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (6, 1, 'Scrum Master');
INSERT INTO users (username, email) VALUES ('intern', 'intern@example.com');
INSERT INTO projects (name, description, budget, status) VALUES ('Eta', 'Project Eta', 2000.00, 'active');
INSERT INTO tasks (project_id, title, priority) VALUES (7, 'Documentation', 4);
INSERT INTO task_comments (task_id, author_id, content) VALUES (7, 2, 'Updating readme');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (7, 2, 'Junior');
INSERT INTO users (username, email) VALUES ('support', 'support@example.com');
INSERT INTO projects (name, description, budget, status) VALUES ('Theta', 'Project Theta', 500.00, 'completed');
INSERT INTO tasks (project_id, title, priority) VALUES (8, 'Close tickets', 2);
INSERT INTO task_comments (task_id, author_id, content) VALUES (8, 1, 'All clear');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (8, 1, 'Support');
INSERT INTO users (username, email) VALUES ('client', 'client@example.com');
INSERT INTO projects (name, description, budget, status) VALUES ('Iota', 'Project Iota', 50000.00, 'planning');
INSERT INTO tasks (project_id, title, priority) VALUES (9, 'Review proposal', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (9, 1, 'Awaiting approval');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (9, 1, 'Client');
INSERT INTO users (username, email) VALUES ('guest', 'guest@example.com');
INSERT INTO projects (name, description, budget, status) VALUES ('Kappa', 'Project Kappa', 100.00, 'in-progress');
INSERT INTO tasks (project_id, title, priority) VALUES (10, 'Onboarding', 5);
INSERT INTO task_comments (task_id, author_id, content) VALUES (10, 2, 'New hire set');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (10, 2, 'Consultant');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;