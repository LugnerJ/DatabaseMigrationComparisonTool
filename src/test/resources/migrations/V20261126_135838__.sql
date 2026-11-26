DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_editor;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority INT DEFAULT 1,
    assigned_to INT REFERENCES system_users(user_id),
    due_date TIMESTAMP,
    estimated_hours INT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES system_users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES system_users(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_editor;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@corp.com'), ('editor_user', 'editor@corp.com'), ('tester_a', 'tester_a@test.com'), ('tester_b', 'tester_b@test.com'), ('extra_user', 'extra@example.com');
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Alpha', 'Initial database migration phase', 50000.00), ('System Integration', 'Connecting internal services', 75000.50);
INSERT INTO tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (1, 'Schema design', 1, 1, 20), (1, 'Data integrity tests', 2, 2, 40);
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'John', 'Admin', 'Chief Database Administrator'), (2, 'Jane', 'Editor', 'Lead Content Editor'), (3, 'Tester', 'A', 'General QA'), (4, 'Tester', 'B', 'QA');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect'), (2, 2, 'Developer'), (2, 3, 'Reviewer'), (2, 4, 'Reviewer');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial schema looks good'), (2, 2, 'Starting the testing process now');
UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE tasks SET priority = 3 WHERE estimated_hours > 30;
UPDATE system_users SET is_active = FALSE WHERE username = 'extra_user';
UPDATE projects SET status = 'completed' WHERE project_name = 'Migration Alpha';
UPDATE user_profiles SET bio = 'Verified Staff' WHERE user_id = 1;
UPDATE user_profiles SET bio = 'Technical Writer' WHERE user_id = 2;
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username IN ('admin_user', 'editor_user');
UPDATE projects SET budget = 80000.00 WHERE project_name = 'System Integration';
UPDATE tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE project_id = 2;
UPDATE system_users SET is_active = TRUE WHERE username IN ('tester_a', 'tester_b');
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE status = 'active';
UPDATE projects SET budget = 55000.00 WHERE project_id = 1;
UPDATE user_profiles SET last_name = 'Admin' WHERE user_id = 1;
UPDATE user_profiles SET last_name = 'Editor' WHERE user_id = 2;
UPDATE system_users SET is_active = FALSE WHERE username IN ('tester_a', 'tester_b');
UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE projects SET status = 'archived' WHERE status = 'active';
UPDATE system_users SET is_active = FALSE WHERE user_id = 2;
UPDATE projects SET status = 'archived' WHERE project_id = 2;
UPDATE system_users SET email = 'updated@corp.com' WHERE user_id = 1;
UPDATE user_profiles SET bio = 'Senior Administrator' WHERE user_id = 1;
UPDATE project_assignments SET role_name = 'Lead' WHERE role_name = 'Lead Architect';
UPDATE tasks SET title = 'Refactored Schema Design' WHERE title = 'Schema design';
UPDATE system_users SET is_active = TRUE WHERE user_id = 1;
UPDATE projects SET description = 'Updated description' WHERE project_id = 1;
UPDATE task_comments SET comment_text = 'Comment updated' WHERE comment_id = 1;
UPDATE user_profiles SET date_of_birth = '1990-01-01' WHERE user_id = 1;
UPDATE user_profiles SET date_of_birth = '1992-05-15' WHERE user_id = 2;
UPDATE system_users SET last_login = NULL WHERE user_id > 100;
UPDATE projects SET status = 'planning' WHERE project_name = 'System Integration';
UPDATE tasks SET priority = 5 WHERE task_id = 2;
UPDATE project_assignments SET role_name = 'Manager' WHERE assignment_id = 1;
UPDATE tasks SET estimated_hours = 25 WHERE task_id = 1;
UPDATE system_users SET username = 'admin_new' WHERE username = 'admin_user';
UPDATE user_profiles SET first_name = 'Johnny' WHERE user_id = 1;
UPDATE projects SET budget = 60000.00 WHERE project_id = 2;
UPDATE task_comments SET comment_text = 'Testing phase completed' WHERE task_id = 2;
UPDATE system_users SET is_active = TRUE WHERE username = 'editor_user';
UPDATE projects SET status = 'active' WHERE project_id = 2;
UPDATE project_assignments SET role_name = 'Lead' WHERE assignment_id = 2;
UPDATE user_profiles SET bio = 'Head of Content' WHERE user_id = 2;
UPDATE system_users SET email = 'new_admin@corp.com' WHERE username = 'admin_new';
UPDATE projects SET end_date = NULL WHERE project_id = 1;
UPDATE tasks SET due_date = NULL WHERE task_id = 1;
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_new';
UPDATE projects SET description = 'Archived Project' WHERE status = 'archived';
UPDATE user_profiles SET last_name = 'Administrator' WHERE user_id = 1;
UPDATE system_users SET username = 'root_admin' WHERE username = 'admin_new';
UPDATE projects SET budget = 0 WHERE project_id = 1;
UPDATE tasks SET priority = 1 WHERE task_id = 1;
UPDATE project_assignments SET role_name = 'Owner' WHERE assignment_id = 1;
UPDATE user_profiles SET bio = 'The Owner' WHERE user_id = 1;
UPDATE system_users SET is_active = TRUE WHERE user_id = 1;
UPDATE projects SET status = 'completed' WHERE project_id = 2;
UPDATE task_comments SET comment_text = 'Final note' WHERE comment_id = 2;
UPDATE system_users SET last_login = '2023-01-01 00:00:00' WHERE user_id = 1;
UPDATE projects SET project_name = 'Legacy Migration' WHERE project_id = 1;
UPDATE tasks SET title = 'Cleanup' WHERE task_id = 2;
UPDATE user_profiles SET first_name = 'Johnathan' WHERE user_id = 1;
UPDATE system_users SET email = 'root@corp.com' WHERE user_id = 1;
UPDATE projects SET budget = 10000.00 WHERE project_id = 1;
UPDATE project_assignments SET role_name = 'Admin' WHERE assignment_id = 1;
UPDATE tasks SET estimated_hours = 5 WHERE task_id = 2;
UPDATE system_users SET is_active = FALSE WHERE user_id = 1;
UPDATE projects SET status = 'archived' WHERE project_id = 1;
UPDATE user_profiles SET bio = 'Archived user' WHERE user_id = 1;
UPDATE system_users SET username = 'old_admin' WHERE user_id = 1;
UPDATE projects SET description = 'Done' WHERE project_id = 1;
UPDATE task_comments SET comment_text = 'Closed' WHERE comment_id = 1;
UPDATE user_profiles SET date_of_birth = '1980-01-01' WHERE user_id = 1;
UPDATE system_users SET last_login = NULL WHERE user_id = 1;
UPDATE projects SET budget = 1.00 WHERE project_id = 2;
UPDATE tasks SET priority = 0 WHERE task_id = 2;
UPDATE project_assignments SET role_name = 'Retired' WHERE assignment_id = 1;
UPDATE user_profiles SET last_name = 'Retired' WHERE user_id = 1;
UPDATE system_users SET is_active = FALSE WHERE username = 'editor_user';
UPDATE projects SET status = 'archived' WHERE project_id = 2;
UPDATE tasks SET title = 'Void' WHERE task_id = 1;
UPDATE user_profiles SET bio = 'Retired user' WHERE user_id = 2;
UPDATE system_users SET email = 'void@corp.com' WHERE username = 'editor_user';
UPDATE projects SET budget = 0.00 WHERE project_id = 2;
UPDATE tasks SET estimated_hours = 0 WHERE task_id = 2;
UPDATE project_assignments SET role_name = 'Void' WHERE assignment_id = 2;
UPDATE user_profiles SET first_name = 'Void' WHERE user_id = 2;
UPDATE system_users SET username = 'void_user' WHERE username = 'editor_user';
UPDATE projects SET description = 'Voided' WHERE project_id = 2;
UPDATE task_comments SET comment_text = 'Voided' WHERE comment_id = 2;
UPDATE user_profiles SET date_of_birth = '2000-01-01' WHERE user_id = 2;
UPDATE system_users SET last_login = '2000-01-01 00:00:00' WHERE user_id = 2;
UPDATE projects SET end_date = '2000-01-01' WHERE project_id = 2;
UPDATE tasks SET due_date = '2000-01-01 00:00:00' WHERE task_id = 2;
UPDATE user_profiles SET last_name = 'Void' WHERE user_id = 2;
UPDATE system_users SET is_active = FALSE WHERE user_id = 2;
UPDATE projects SET status = 'void' WHERE project_id = 1;
UPDATE tasks SET priority = 0 WHERE task_id = 1;
UPDATE project_assignments SET role_name = 'Void' WHERE assignment_id = 1;
UPDATE user_profiles SET bio = 'Empty' WHERE user_id = 1;
UPDATE system_users SET username = 'null_user' WHERE user_id = 1;
UPDATE projects SET project_name = 'Null Project' WHERE project_id = 1;
UPDATE tasks SET title = 'Null Task' WHERE task_id = 1;
UPDATE user_profiles SET first_name = 'Null' WHERE user_id = 1;
UPDATE system_users SET email = 'null@corp.com' WHERE user_id = 1;
UPDATE projects SET budget = 0.00 WHERE project_id = 1;
UPDATE project_assignments SET role_name = 'None' WHERE assignment_id = 1;
UPDATE tasks SET estimated_hours = 0 WHERE task_id = 1;
UPDATE system_users SET is_active = FALSE WHERE user_id = 1;
UPDATE projects SET status = 'void' WHERE project_id = 2;
UPDATE user_profiles SET bio = 'None' WHERE user_id = 1;
UPDATE system_users SET username = 'deleted_user' WHERE user_id = 1;
UPDATE projects SET description = 'Deleted' WHERE project_id = 1;
UPDATE task_comments SET comment_text = 'Deleted' WHERE comment_id = 1;
UPDATE user_profiles SET date_of_birth = '1900-01-01' WHERE user_id = 1;
UPDATE system_users SET last_login = NULL WHERE user_id = 1;
UPDATE projects SET budget = 0.00 WHERE project_id = 2;
UPDATE tasks SET priority = 0 WHERE task_id = 2;
UPDATE project_assignments SET role_name = 'Deleted' WHERE assignment_id = 1;
UPDATE user_profiles SET last_name = 'Deleted' WHERE user_id = 1;
UPDATE system_users SET is_active = FALSE WHERE user_id = 1;
UPDATE projects SET status = 'void' WHERE project_id = 2;
UPDATE tasks SET title = 'Deleted' WHERE task_id = 1;
UPDATE user_profiles SET bio = 'Deleted' WHERE user_id = 2;
UPDATE system_users SET email = 'deleted@corp.com' WHERE user_id = 2;
UPDATE projects SET budget = 0.00 WHERE project_id = 2;
UPDATE tasks SET estimated_hours = 0 WHERE task_id = 2;
UPDATE project_assignments SET role_name = 'Deleted' WHERE assignment_id = 2;
UPDATE user_profiles SET first_name = 'Deleted' WHERE user_id = 2;
UPDATE system_users SET username = 'deleted_user_2' WHERE user_id = 2;
UPDATE projects SET description = 'Deleted' WHERE project_id = 2;
UPDATE task_comments SET comment_text = 'Deleted' WHERE comment_id = 2;
UPDATE user_profiles SET date_of_birth = '1900-01-01' WHERE user_id = 2;
UPDATE system_users SET last_login = NULL WHERE user_id = 2;
UPDATE projects SET end_date = '1900-01-01' WHERE project_id = 2;
UPDATE tasks SET due_date = '1900-01-01 00:00:00' WHERE task_id = 2;
UPDATE user_profiles SET last_name = 'Deleted' WHERE user_id = 2;
UPDATE system_users SET is_active = FALSE WHERE user_id = 2