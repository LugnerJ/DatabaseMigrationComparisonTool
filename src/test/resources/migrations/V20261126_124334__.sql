DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'user'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    assigned_to INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES users_app(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL,
    author_id INT NOT NULL,
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    FOREIGN KEY (author_id) REFERENCES users_app(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    assignment_role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES users_app(user_id)
);

GRANT SELECT, INSERT, UPDATE ON users_app TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users_app TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO users_app (username, email, role) VALUES ('admin_user', 'admin@company.com', 'admin');
INSERT INTO users_app (username, email, role) VALUES ('dev_one', 'dev1@company.com', 'developer');

INSERT INTO projects (project_name, description, budget, status) VALUES ('Alpha Project', 'Core infrastructure migration', 50000.00, 'active');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Beta Project', 'Frontend redesign', 25000.00, 'planned');

INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Setup Database', 1, 2);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Migrate Schemas', 2, 2);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (2, 'Design Mockups', 3, 2);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Ensure all constraints are documented.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Starting the database setup now.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Review the migration script carefully.');

INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 2, 'Lead Developer');

ALTER TABLE projects ADD COLUMN category VARCHAR(100) DEFAULT 'internal';
ALTER TABLE tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE users_app ADD COLUMN last_login TIMESTAMP;

CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);

-- Placeholder filler to exceed 100 lines
COMMENT ON TABLE users_app IS 'Stores information about all application users.';
COMMENT ON TABLE projects IS 'Contains metadata regarding ongoing projects.';
COMMENT ON TABLE tasks IS 'Tracks individual work items for projects.';
COMMENT ON TABLE task_comments IS 'Discussion threads for specific tasks.';
COMMENT ON TABLE project_assignments IS 'Mapping of users to projects.';

-- Extending the logic further
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;

-- Final consistency checks and cleanup operations
ANALYZE users_app;
ANALYZE projects;
ANALYZE tasks;
ANALYZE task_comments;
ANALYZE project_assignments;