DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    department_code INTEGER,
    priority_level INTEGER
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_profiles(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to_user_id INTEGER REFERENCES users_profiles(id),
    completion_percentage INTEGER DEFAULT 0,
    tags VARCHAR(100)[],
    metadata_info TEXT
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users_profiles(id),
    content TEXT NOT NULL,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    visibility_mode VARCHAR(20) DEFAULT 'public'
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users_profiles(id),
    hours_allocated NUMERIC(8, 2),
    assignment_start TIMESTAMP,
    assignment_end TIMESTAMP,
    internal_notes TEXT
);
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users_profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_manager;
GRANT SELECT ON users_profiles TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON project_tasks TO app_viewer;
INSERT INTO users_profiles (username, email) VALUES ('admin_user', 'admin@enterprise.com');
INSERT INTO projects (name, budget, priority_level) VALUES ('Alpha Phase', 50000.00, 1);
INSERT INTO projects (name, budget, priority_level) VALUES ('Beta Phase', 75000.50, 2);
INSERT INTO project_tasks (project_id, title, description, completion_percentage) VALUES (1, 'Setup environment', 'Initialize server and DB', 100);
INSERT INTO project_tasks (project_id, title, description, completion_percentage) VALUES (1, 'Migrate data', 'Move legacy records', 50);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Data migration in progress');
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (1, 1, 10.5);
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN classification_level INTEGER;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN region VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN priority_weight INTEGER DEFAULT 0;
INSERT INTO projects (name, budget, priority_level, category) VALUES ('Gamma Phase', 120000.00, 3, 'R&D');
INSERT INTO project_tasks (project_id, title, description, completion_percentage, difficulty_rating) VALUES (3, 'Research phase', 'Market analysis', 10, 5);
UPDATE project_tasks SET completion_percentage = 60 WHERE id = 2;
UPDATE projects SET budget = 55000.00 WHERE id = 1;
DELETE FROM task_comments WHERE id = 1;
INSERT INTO task_comments (task_id, author_id, content, visibility_mode) VALUES (2, 1, 'Re-evaluation of migration', 'private');
INSERT INTO project_members (user_id, project_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (user_id, project_id, role_name) VALUES (1, 3, 'Strategic Advisor');
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM users_profiles;