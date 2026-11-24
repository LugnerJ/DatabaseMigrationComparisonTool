DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INT UNIQUE REFERENCES users(id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INT DEFAULT 1,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES users(id),
    due_date DATE,
    estimated_hours INT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES users(id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    hours_logged INT,
    assignment_date DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON team_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN security_level INT;
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN parent_task_id INT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_manager_id INT;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Design', 'Building B', 1500000.00);
INSERT INTO users (username, email, department_id, bio) VALUES ('admin_user', 'admin@corp.com', 1, 'System Administrator');
INSERT INTO users (username, email, department_id, bio) VALUES ('dev_one', 'dev1@corp.com', 1, 'Backend Developer');
INSERT INTO projects (project_name, start_date, status) VALUES ('Migrate Legacy DB', '2023-01-01', 'in-progress');
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Optimize Queries', 2);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Ensure all constraints are documented.');
INSERT INTO project_assignments (project_id, user_id, hours_logged) VALUES (1, 2, 40);

UPDATE projects SET priority = 5 WHERE project_name = 'Migrate Legacy DB';
UPDATE users SET is_active = TRUE WHERE username = 'dev_one';
UPDATE tasks SET estimated_hours = 120 WHERE title = 'Optimize Queries';
UPDATE departments SET budget = 6000000.00 WHERE name = 'Engineering';

DELETE FROM task_comments WHERE comment_body = 'Invalid entry';
DELETE FROM project_assignments WHERE hours_logged = 0;

SELECT id, username FROM users WHERE department_id = 1;
SELECT * FROM projects WHERE status = 'in-progress';
SELECT count(*) FROM tasks WHERE assigned_to = 2;
SELECT SUM(budget) FROM departments;
SELECT d.name, u.username FROM departments d LEFT JOIN users u ON d.id = u.department_id;
SELECT t.title, p.project_name FROM tasks t JOIN projects p ON t.project_id = p.id;
SELECT * FROM users ORDER BY username ASC;
SELECT * FROM projects WHERE start_date > '2022-12-31';
SELECT MAX(estimated_hours) FROM tasks;
SELECT MIN(budget) FROM departments;
SELECT * FROM task_comments ORDER BY created_at DESC LIMIT 10;
SELECT AVG(hours_logged) FROM project_assignments;
SELECT DISTINCT role FROM team_members;
SELECT * FROM users WHERE email LIKE '%@corp.com';
SELECT id, username FROM users WHERE id IN (SELECT DISTINCT assigned_to FROM tasks);
SELECT project_id, COUNT(*) FROM tasks GROUP BY project_id;
SELECT project_id, SUM(estimated_hours) FROM tasks GROUP BY project_id HAVING SUM(estimated_hours) > 10;