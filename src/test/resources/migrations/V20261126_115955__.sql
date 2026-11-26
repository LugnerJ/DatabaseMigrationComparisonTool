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
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location VARCHAR(255),
    budget NUMERIC(15, 2) DEFAULT 0.00
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    is_admin BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    department_id INTEGER REFERENCES departments(id),
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours REAL,
    actual_hours REAL
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role VARCHAR(100)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
ALTER TABLE users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS manager_id INTEGER REFERENCES users(id);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS difficulty_level INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(255)[];
INSERT INTO departments (name, code, location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, location) VALUES ('Human Resources', 'HR', 'Building B');
INSERT INTO departments (name, code, location) VALUES ('Marketing', 'MKT', 'Building C');
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('jdoe', 'john@example.com', 'John', 'Doe', 1);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('asmith', 'alice@example.com', 'Alice', 'Smith', 2);
INSERT INTO projects (title, description, owner_id, status) VALUES ('System Migration', 'Migrate DB to PG16', 1, 'in-progress');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (1, 'Refactor schema', 1, 'in-progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Started migration planning');
UPDATE projects SET status = 'active' WHERE title = 'System Migration';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'jdoe';
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO team_members (user_id, department_id, role_title) VALUES (1, 1, 'Senior Engineer');
INSERT INTO team_members (user_id, department_id, role_title) VALUES (2, 2, 'HR Specialist');
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_users_department_id ON users(department_id);
CREATE INDEX idx_projects_owner_id ON projects(owner_id);
CREATE INDEX idx_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_departments_code ON departments(code);
COMMIT;