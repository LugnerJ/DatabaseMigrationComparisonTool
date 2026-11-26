DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    completed_at TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    hours_allocated INTEGER,
    status VARCHAR(20)
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO departments (department_name, location_code) VALUES ('Engineering', 'NYC');
INSERT INTO departments (department_name, location_code) VALUES ('Marketing', 'LON');
INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@example.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_mkt', 'bob@example.com', 2);
INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Alpha Platform', '2023-01-01', 50000.00, 1);
INSERT INTO project_categories (category_name, description) VALUES ('Infrastructure', 'Core system components');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Setup Database', 10);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration completed.');
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (1, 1, 40);

ALTER TABLE users ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score FLOAT;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_projects_name ON projects(project_name);
CREATE INDEX idx_tasks_priority ON project_tasks(priority);
CREATE INDEX idx_departments_name ON departments(department_name);
CREATE INDEX idx_users_department ON users(department_id);
CREATE INDEX idx_assignments_status ON project_assignments(status);
CREATE INDEX idx_tasks_due_date ON project_tasks(due_date);
CREATE INDEX idx_comments_user ON task_comments(user_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_members_user ON project_members(user_id);
CREATE INDEX idx_departments_location ON departments(location_code);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_tasks_title ON project_tasks(title);
CREATE INDEX idx_projects_start_date ON projects(start_date);
CREATE INDEX idx_assignments_hours ON project_assignments(hours_allocated);