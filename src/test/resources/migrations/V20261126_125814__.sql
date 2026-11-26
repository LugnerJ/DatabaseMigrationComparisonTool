DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS viewer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_bio TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10)
);

CREATE TABLE project_categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(100) UNIQUE NOT NULL,
    priority_level INTEGER,
    description TEXT
);

CREATE TABLE user_projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(id),
    category_id INTEGER REFERENCES project_categories(id),
    title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES user_projects(id),
    assigned_user_id INTEGER REFERENCES users(id),
    task_name VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE viewer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO viewer_role;
GRANT manager_role TO app_user;

INSERT INTO users (username, email, profile_bio) VALUES ('admin', 'admin@example.com', 'System Administrator');
INSERT INTO project_categories (name, slug, priority_level) VALUES ('Development', 'dev', 1);
INSERT INTO project_categories (name, slug, priority_level) VALUES ('Marketing', 'mkt', 2);
INSERT INTO project_categories (name, slug, priority_level) VALUES ('Design', 'dsn', 3);

INSERT INTO user_projects (owner_id, title, status) VALUES (1, 'Legacy Migration', 'active');

INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Refactor Base', 'Cleanup core database modules');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Optimize Index', 'Improve query performance');

ALTER TABLE users ADD COLUMN age INTEGER;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE users ADD COLUMN salary_level INTEGER;
ALTER TABLE users ADD COLUMN clearance_level INTEGER;
ALTER TABLE users ADD COLUMN home_office BOOLEAN;
ALTER TABLE users ADD COLUMN remote_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);

ALTER TABLE project_categories ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_categories ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_categories ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_project_owner ON user_projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_user_id);
CREATE INDEX idx_category_slug ON project_categories(slug);

COMMIT;