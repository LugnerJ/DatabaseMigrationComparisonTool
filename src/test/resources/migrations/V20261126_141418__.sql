DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP,
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE,
    department_code VARCHAR(10)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    content TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    task_type VARCHAR(50),
    tags TEXT[],
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    is_read BOOLEAN DEFAULT FALSE,
    importance_level VARCHAR(20)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_primary_contact BOOLEAN DEFAULT FALSE,
    access_level INTEGER DEFAULT 1,
    notes TEXT,
    effective_start_date TIMESTAMP,
    effective_end_date TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
INSERT INTO users (username, email, account_level) VALUES ('admin', 'admin@corp.com', 99);
INSERT INTO users (username, email, account_level) VALUES ('dev_lead', 'dev@corp.com', 5);
INSERT INTO projects (name, status, budget) VALUES ('Legacy System Migration', 'IN_PROGRESS', 50000.00);
INSERT INTO projects (name, status, budget) VALUES ('Cloud Infrastructure', 'PLANNED', 120000.00);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Setup DB schemas', 10);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Configure security', 20);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'Provision VMs', 40);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Starting migration work');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Awaiting approvals');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN migration_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN max_budget_limit NUMERIC(12, 2);
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_task_assigned ON tasks(assigned_user_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_task_due ON tasks(due_date);
CREATE INDEX idx_project_start ON projects(start_date);
CREATE INDEX idx_user_active ON users(is_active);
CREATE INDEX idx_task_completed ON tasks(is_completed);
CREATE INDEX idx_project_dept ON projects(department_code);
CREATE INDEX idx_task_severity ON tasks(severity);
CREATE INDEX idx_comment_read ON task_comments(is_read);
CREATE INDEX idx_assignment_role ON project_assignments(role_name);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_name ON projects(name);
CREATE INDEX idx_tasks_title ON tasks(title);
CREATE INDEX idx_comments_user ON task_comments(user_id);
CREATE INDEX idx_assignments_start ON project_assignments(effective_start_date);