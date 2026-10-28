DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    client_name VARCHAR(255)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@company.com', 'System Admin');
INSERT INTO users (username, email, full_name) VALUES ('dev_one', 'dev1@company.com', 'Developer One');
INSERT INTO projects (name, description, budget, status) VALUES ('Alpha', 'Initial migration project', 50000.00, 'in-progress');
INSERT INTO projects (name, description, budget, status) VALUES ('Beta', 'Refactoring legacy code', 75000.00, 'planning');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup Database', 1, 10);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'API Design', 2, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Module A', 3, 40);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Working on the routes');
INSERT INTO project_assignments (project_id, user_id, role_name, joined_at) VALUES (1, 2, 'Lead Developer', '2023-01-01');
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_tasks_priority ON tasks(priority);
CREATE INDEX idx_projects_client ON projects(client_name);
CREATE INDEX idx_task_comments_user ON task_comments(user_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_tasks_deadline ON tasks(deadline);
CREATE INDEX idx_projects_budget ON projects(budget);
CREATE INDEX idx_project_assignments_role ON project_assignments(role_name);
CREATE INDEX idx_tasks_completed ON tasks(is_completed);
CREATE INDEX idx_users_active ON users(is_active);
CREATE INDEX idx_projects_start ON projects(start_date);
CREATE INDEX idx_projects_end ON projects(end_date);
CREATE INDEX idx_task_comments_time ON task_comments(posted_at);
CREATE INDEX idx_users_joined ON users(created_at);
CREATE INDEX idx_projects_name ON projects(name);
CREATE INDEX idx_tasks_title ON tasks(title);
CREATE INDEX idx_task_comments_text ON task_comments(comment_text);
CREATE INDEX idx_assignments_joined ON project_assignments(joined_at);
CREATE INDEX idx_users_fullname ON users(full_name);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_creator ON tasks(created_by);
CREATE INDEX idx_users_lastlogin ON users(last_login);
CREATE INDEX idx_projects_desc ON projects(description);
CREATE INDEX idx_tasks_hours ON tasks(estimated_hours);