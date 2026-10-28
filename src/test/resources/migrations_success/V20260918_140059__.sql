DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    user_metadata TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(18, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    allocation_percentage INTEGER,
    assigned_date DATE
);
INSERT INTO users (username, email, user_metadata) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (project_name, description, budget) VALUES ('Alpha Project', 'Initial development phase', 50000.00);
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Setup DB', 'Initialize database schema');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app;
REVOKE ALL ON users FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_project_manager ON projects(created_by);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_user_name ON users(username);
CREATE INDEX idx_projects_budget ON projects(budget);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_users_active ON users(is_active);
CREATE INDEX idx_members_user ON project_members(user_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_comments_user ON task_comments(user_id);
CREATE INDEX idx_projects_priority ON projects(priority);
CREATE INDEX idx_tasks_completed ON project_tasks(is_completed);
CREATE INDEX idx_users_created ON users(created_at);
CREATE INDEX idx_projects_start ON projects(start_date);
CREATE INDEX idx_tasks_estimated ON project_tasks(estimated_hours);
CREATE INDEX idx_assignments_date ON project_assignments(assigned_date);
CREATE INDEX idx_comments_time ON task_comments(timestamp);
CREATE INDEX idx_projects_name ON projects(project_name);
CREATE INDEX idx_tasks_title ON project_tasks(title);
CREATE INDEX idx_members_role ON project_members(role);
CREATE INDEX idx_users_balance ON users(account_balance);
CREATE INDEX idx_projects_version ON projects(version);
CREATE INDEX idx_tasks_priority ON project_tasks(priority_level);
CREATE INDEX idx_assignments_percentage ON project_assignments(allocation_percentage);
CREATE INDEX idx_projects_category ON projects(category);
CREATE INDEX idx_users_last_login ON users(last_login);
CREATE INDEX idx_users_login_count ON users(login_count);
CREATE INDEX idx_projects_end ON projects(end_date);
CREATE INDEX idx_tasks_details ON project_tasks(details);
CREATE INDEX idx_comments_text ON task_comments(comment_text);
CREATE INDEX idx_members_join ON project_members(joined_at);
CREATE INDEX idx_assignments_id ON project_assignments(assignment_id);
CREATE INDEX idx_comments_id ON task_comments(comment_id);
CREATE INDEX idx_members_id ON project_members(member_id);
CREATE INDEX idx_tasks_id ON project_tasks(task_id);
CREATE INDEX idx_projects_id ON projects(project_id);
CREATE INDEX idx_users_id ON users(user_id);