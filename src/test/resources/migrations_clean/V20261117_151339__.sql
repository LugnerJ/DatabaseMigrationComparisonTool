DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date DATE,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    member_id INTEGER REFERENCES project_members(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Product', 'PRD');

INSERT INTO users (username, email, department_id) VALUES ('admin_user', 'admin@corp.local', 1);
INSERT INTO users (username, email, department_id) VALUES ('dev_user', 'dev@corp.local', 1);

INSERT INTO projects (name, description, owner_id, budget) VALUES ('Migration Project', 'Database migration to PostgreSQL 16', 1, 50000.00);

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Data Import', 2, 20);

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Design looks solid.');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20) DEFAULT 'assigned';
ALTER TABLE users ADD COLUMN authentication_token VARCHAR(500);
ALTER TABLE projects ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

-- Ensuring a clean state for recurring updates
UPDATE users SET status = 'active' WHERE status IS NULL;
UPDATE projects SET budget = 0 WHERE budget IS NULL;
UPDATE project_tasks SET completed = FALSE WHERE completed IS NULL;

-- Final index creation for performance
CREATE INDEX idx_users_dept ON users(department_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_assignments_task ON project_assignments(task_id);
CREATE INDEX idx_tasks_priority ON project_tasks(priority);
CREATE INDEX idx_projects_name ON projects(name);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_dept_code ON departments(code);
CREATE INDEX idx_tasks_due ON project_tasks(due_date);
CREATE INDEX idx_members_user ON project_members(user_id);
CREATE INDEX idx_assignments_member ON project_assignments(member_id);
CREATE INDEX idx_comments_user ON task_comments(user_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_start ON projects(start_date);
CREATE INDEX idx_tasks_completed ON project_tasks(completed);
CREATE INDEX idx_departments_name ON departments(name);
CREATE INDEX idx_project_members_role ON project_members(role);
CREATE INDEX idx_task_comments_created ON task_comments(created_at)