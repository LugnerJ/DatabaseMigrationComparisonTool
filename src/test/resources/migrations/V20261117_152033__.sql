DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    resource_id INTEGER REFERENCES users(user_id),
    allocation_percentage INTEGER DEFAULT 100,
    start_date DATE,
    end_date DATE
);

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, owner_id, budget) VALUES ('Main System Migration', 1, 50000.00);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20);

CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_task ON project_assignments(task_id);
CREATE INDEX idx_assignment_resource ON project_assignments(resource_id);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_project_members_user ON project_members(user_id);
CREATE INDEX idx_project_members_proj ON project_members(project_id);
CREATE INDEX idx_task_comments_author ON task_comments(author_id);
CREATE INDEX idx_assignments_start ON project_assignments(start_date);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_users_active ON users(is_active);
CREATE INDEX idx_tasks_due ON project_tasks(due_date);
CREATE INDEX idx_projects_budget ON projects(budget);
CREATE INDEX idx_users_dept ON users(department);
CREATE INDEX idx_tasks_complexity ON project_tasks(complexity_score);
CREATE INDEX idx_comments_date ON task_comments(created_at);
CREATE INDEX idx_assignments_end ON project_assignments(end_date);
CREATE INDEX idx_members_role ON project_members(role_name);
CREATE INDEX idx_projects_version ON projects(version_code);
CREATE INDEX idx_tasks_priority ON project_tasks(priority);
CREATE INDEX idx_users_last_login ON users(last_login);
CREATE INDEX idx_tasks_category ON project_tasks(category);
CREATE INDEX idx_comments_internal ON task_comments(is_internal);
CREATE INDEX idx_members_remote ON project_members(is_remote);
CREATE INDEX idx_assignments_allocation ON project_assignments(allocation_percentage);