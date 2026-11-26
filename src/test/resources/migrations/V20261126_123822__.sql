DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_role;
CREATE USER app_user_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    department_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(18, 2),
    status TEXT DEFAULT 'planned',
    manager_id INTEGER REFERENCES users_app(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    status TEXT DEFAULT 'todo'
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    changed_by INTEGER REFERENCES users_app(user_id),
    change_type TEXT,
    old_value TEXT,
    new_value TEXT,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_name TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_role;
INSERT INTO users_app (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Migration Alpha', '2023-01-01', 50000.00, 'active');
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Initialize Database', 'Run the core migration scripts', 1);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial migration task created.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO task_history (task_id, changed_by, change_type, new_value) VALUES (1, 1, 'CREATE', 'Task initialized');
INSERT INTO users_app (username, email, bio) VALUES ('dev_user_01', 'dev01@example.com', 'Junior Developer');
INSERT INTO users_app (username, email, bio) VALUES ('dev_user_02', 'dev02@example.com', 'Junior Developer');
INSERT INTO users_app (username, email, bio) VALUES ('dev_user_03', 'dev03@example.com', 'Junior Developer');
INSERT INTO users_app (username, email, bio) VALUES ('dev_user_04', 'dev04@example.com', 'Junior Developer');
INSERT INTO users_app (username, email, bio) VALUES ('dev_user_05', 'dev05@example.com', 'Junior Developer');
INSERT INTO users_app (username, email, bio) VALUES ('dev_user_06', 'dev06@example.com', 'Junior Developer');
INSERT INTO users_app (username, email, bio) VALUES ('dev_user_07', 'dev07@example.com', 'Junior Developer');
INSERT INTO users_app (username, email, bio) VALUES ('dev_user_08', 'dev08@example.com', 'Junior Developer');
INSERT INTO users_app (username, email, bio) VALUES ('dev_user_09', 'dev09@example.com', 'Junior Developer');
INSERT INTO users_app (username, email, bio) VALUES ('dev_user_10', 'dev10@example.com', 'Junior Developer');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Project B', '2023-02-01', 10000.00, 'open');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Project C', '2023-03-01', 20000.00, 'open');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Project D', '2023-04-01', 30000.00, 'open');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Project E', '2023-05-01', 40000.00, 'open');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Project F', '2023-06-01', 50000.00, 'open');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Project G', '2023-07-01', 60000.00, 'open');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Project H', '2023-08-01', 70000.00, 'open');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Project I', '2023-09-01', 80000.00, 'open');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Project J', '2023-10-01', 90000.00, 'open');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Project K', '2023-11-01', 100000.00, 'open');
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Task B1', 'Subtask B1', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (3, 'Task C1', 'Subtask C1', 3);
INSERT INTO tasks (project_id, title, description, priority) VALUES (4, 'Task D1', 'Subtask D1', 4);
INSERT INTO tasks (project_id, title, description, priority) VALUES (5, 'Task E1', 'Subtask E1', 5);
INSERT INTO tasks (project_id, title, description, priority) VALUES (6, 'Task F1', 'Subtask F1', 6);
INSERT INTO tasks (project_id, title, description, priority) VALUES (7, 'Task G1', 'Subtask G1', 7);
INSERT INTO tasks (project_id, title, description, priority) VALUES (8, 'Task H1', 'Subtask H1', 8);
INSERT INTO tasks (project_id, title, description, priority) VALUES (9, 'Task I1', 'Subtask I1', 9);
INSERT INTO tasks (project_id, title, description, priority) VALUES (10, 'Task J1', 'Subtask J1', 10);
INSERT INTO tasks (project_id, title, description, priority) VALUES (11, 'Task K1', 'Subtask K1', 1);
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Comment 1');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Comment 2');
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 4, 'Comment 3');
INSERT INTO task_comments (task_id, user_id, content) VALUES (5, 5, 'Comment 4');
INSERT INTO task_comments (task_id, user_id, content) VALUES (6, 6, 'Comment 5');
INSERT INTO task_comments (task_id, user_id, content) VALUES (7, 7, 'Comment 6');
INSERT INTO task_comments (task_id, user_id, content) VALUES (8, 8, 'Comment 7');
INSERT INTO task_comments (task_id, user_id, content) VALUES (9, 9, 'Comment 8');
INSERT INTO task_comments (task_id, user_id, content) VALUES (10, 10, 'Comment 9');
INSERT INTO task_comments (task_id, user_id, content) VALUES (11, 11, 'Comment 10');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Dev');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 3, 'Dev');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (4, 4, 'Dev');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (5, 5, 'Dev');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (6, 6, 'Dev');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (7, 7, 'Dev');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (8, 8, 'Dev');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (9, 9, 'Dev');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (10, 10, 'Dev');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (11, 11, 'Dev');
INSERT INTO task_history (task_id, changed_by, change_type, new_value) VALUES (2, 2, 'UPDATE', 'Status change');
INSERT INTO task_history (task_id, changed_by, change_type, new_value) VALUES (3, 3, 'UPDATE', 'Status change');
INSERT INTO task_history (task_id, changed_by, change_type, new_value) VALUES (4, 4, 'UPDATE', 'Status change');
INSERT INTO task_history (task_id, changed_by, change_type, new_value) VALUES (5, 5, 'UPDATE', 'Status change');
INSERT INTO task_history (task_id, changed_by, change_type, new_value) VALUES (6, 6, 'UPDATE', 'Status change');
INSERT INTO task_history (task_id, changed_by, change_type, new_value) VALUES (7, 7, 'UPDATE', 'Status change');
INSERT INTO task_history (task_id, changed_by, change_type, new_value) VALUES (8, 8, 'UPDATE', 'Status change');
INSERT INTO task_history (task_id, changed_by, change_type, new_value) VALUES (9, 9, 'UPDATE', 'Status change');
INSERT INTO task_history (task_id, changed_by, change_type, new_value) VALUES (10, 10, 'UPDATE', 'Status change');
INSERT INTO task_history (task_id, changed_by, change_type, new_value) VALUES (11, 11, 'UPDATE', 'Status change');
ALTER TABLE users_app ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN severity INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_history ADD COLUMN metadata_info TEXT;