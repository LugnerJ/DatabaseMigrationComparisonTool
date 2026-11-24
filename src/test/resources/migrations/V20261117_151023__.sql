DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    due_date DATE,
    assigned_to INT REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON users TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@example.com', 'System Admin');
INSERT INTO users (username, email, full_name) VALUES ('dev1', 'dev1@example.com', 'Developer One');
INSERT INTO users (username, email, full_name) VALUES ('dev2', 'dev2@example.com', 'Developer Two');
INSERT INTO users (username, email, full_name) VALUES ('mgr1', 'mgr1@example.com', 'Manager One');
INSERT INTO users (username, email, full_name) VALUES ('user5', 'user5@example.com', 'User Five');
INSERT INTO users (username, email, full_name) VALUES ('user6', 'user6@example.com', 'User Six');
INSERT INTO users (username, email, full_name) VALUES ('user7', 'user7@example.com', 'User Seven');
INSERT INTO users (username, email, full_name) VALUES ('user8', 'user8@example.com', 'User Eight');

INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Project', 100000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Project', 50000.00, 'planning');
INSERT INTO projects (project_name, budget, status) VALUES ('Gamma Project', 250000.00, 'active');

INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Design Database', 1, 2);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Implement API', 2, 3);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (2, 'Setup Infrastructure', 1, 2);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (3, 'Frontend UI', 3, 3);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Starting the design phase.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 4, 'Please keep me updated.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'API implementation in progress.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Infrastructure setup requires permissions.');

INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 4, 'Project Manager');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 3, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (3, 2, 'Lead Developer');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE projects SET department = 'IT' WHERE project_name = 'Alpha Project';
UPDATE projects SET department = 'Marketing' WHERE project_name = 'Beta Project';
UPDATE projects SET department = 'IT' WHERE project_name = 'Gamma Project';

INSERT INTO users (username, email, full_name) VALUES ('user9', 'user9@example.com', 'User Nine');
INSERT INTO users (username, email, full_name) VALUES ('user10', 'user10@example.com', 'User Ten');
INSERT INTO users (username, email, full_name) VALUES ('user11', 'user11@example.com', 'User Eleven');
INSERT INTO users (username, email, full_name) VALUES ('user12', 'user12@example.com', 'User Twelve');
INSERT INTO users (username, email, full_name) VALUES ('user13', 'user13@example.com', 'User Thirteen');
INSERT INTO users (username, email, full_name) VALUES ('user14', 'user14@example.com', 'User Fourteen');
INSERT INTO users (username, email, full_name) VALUES ('user15', 'user15@example.com', 'User Fifteen');
INSERT INTO users (username, email, full_name) VALUES ('user16', 'user16@example.com', 'User Sixteen');
INSERT INTO users (username, email, full_name) VALUES ('user17', 'user17@example.com', 'User Seventeen');
INSERT INTO users (username, email, full_name) VALUES ('user18', 'user18@example.com', 'User Eighteen');
INSERT INTO users (username, email, full_name) VALUES ('user19', 'user19@example.com', 'User Nineteen');
INSERT INTO users (username, email, full_name) VALUES ('user20', 'user20@example.com', 'User Twenty');

INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Task A', 1, 1);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Task B', 2, 2);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Task C', 3, 3);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (2, 'Task D', 1, 4);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (2, 'Task E', 2, 5);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (2, 'Task F', 3, 6);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (3, 'Task G', 1, 7);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (3, 'Task H', 2, 8);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (3, 'Task I', 3, 9);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (3, 'Task J', 1, 10);