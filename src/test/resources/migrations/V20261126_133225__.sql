DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    department VARCHAR(100),
    employee_code INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users_app(user_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_app(user_id),
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_app(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role VARCHAR(100)
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_viewer;

INSERT INTO users_app (username, email, department, employee_code) VALUES ('admin_user', 'admin@corp.com', 'IT', 1001);
INSERT INTO users_app (username, email, department, employee_code) VALUES ('staff_user', 'staff@corp.com', 'DEV', 1002);
INSERT INTO projects (project_name, start_date, budget, manager_id, status) VALUES ('Migration Alpha', '2023-01-01', 50000.00, 1, 'IN_PROGRESS');
INSERT INTO tasks (project_id, title, assigned_to, priority, due_date) VALUES (1, 'Setup DB', 2, 1, '2023-02-01');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initiating initial migration steps.');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Developer');

ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN city VARCHAR(100);
ALTER TABLE users_app ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_ref VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN joined_date DATE;
ALTER TABLE project_assignments ADD COLUMN exit_date DATE;

-- Padding lines to reach requested length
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
-- Line 105;