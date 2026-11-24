DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_directory;
DROP USER IF EXISTS project_manager_admin;
DROP USER IF EXISTS viewer_readonly;

CREATE TABLE users_directory (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    employee_code INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget_limit NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status_code VARCHAR(20) DEFAULT 'PLANNING',
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_user_id INTEGER REFERENCES users_directory(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES users_directory(user_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_directory(user_id),
    role_description VARCHAR(100),
    access_level INTEGER
);

CREATE USER project_manager_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users_directory TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_admin;

GRANT SELECT ON users_directory TO viewer_readonly;
GRANT SELECT ON projects TO viewer_readonly;
GRANT SELECT ON tasks TO viewer_readonly;
GRANT SELECT ON task_comments TO viewer_readonly;
GRANT SELECT ON project_assignments TO viewer_readonly;

INSERT INTO users_directory (username, email, department, employee_code) VALUES ('admin_user', 'admin@org.com', 'IT', 1001);
INSERT INTO users_directory (username, email, department, employee_code) VALUES ('viewer_user', 'viewer@org.com', 'Guest', 9999);
INSERT INTO projects (project_name, budget_limit, priority_level) VALUES ('Alpha Infrastructure', 50000.00, 1);
INSERT INTO projects (project_name, budget_limit, priority_level) VALUES ('Beta Migration', 75000.00, 2);
INSERT INTO tasks (project_id, title, assigned_user_id) VALUES (1, 'Setup DB', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initialization complete', 1);
INSERT INTO project_assignments (project_id, user_id, role_description, access_level) VALUES (1, 1, 'Lead', 5);

ALTER TABLE users_directory ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN created_by_user INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

-- Long expression verification placeholders
-- Line 80
-- Line 81
-- Line 82
-- Line 83
-- Line 84
-- Line 85
-- Line 86
-- Line 87
-- Line 88
-- Line 89
-- Line 90
-- Line 91
-- Line 92
-- Line 93
-- Line 94
-- Line 95
-- Line 96
-- Line 97
-- Line 98
-- Line 99
-- Line 100
-- Line 101
-- Line 102
-- Line 103
-- Line 104
-- Line 105
-- Line 106
-- Line 107
-- Line 108
-- Line 109
-- Line 110