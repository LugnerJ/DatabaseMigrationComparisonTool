DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_editor;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES company_departments(dept_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_app(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER,
    status VARCHAR(20),
    deadline TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_app TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE company_departments TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_user_admin;
GRANT SELECT, UPDATE ON TABLE project_tasks TO app_user_editor;
GRANT SELECT ON TABLE projects TO app_user_editor;
INSERT INTO users_app (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users_app (username, email) VALUES ('editor_user', 'editor@example.com');
INSERT INTO company_departments (dept_name, budget, location_code) VALUES ('Engineering', 500000.00, 'NYC');
INSERT INTO company_departments (dept_name, budget, location_code) VALUES ('Marketing', 250000.00, 'LON');
INSERT INTO projects (project_name, start_date, dept_id) VALUES ('Core Migration', '2023-01-01', 1);
INSERT INTO projects (project_name, start_date, dept_id) VALUES ('Q3 Campaign', '2023-07-01', 2);
INSERT INTO project_tasks (project_id, title, priority, status, deadline) VALUES (1, 'Schema Design', 1, 'DONE', '2023-02-01 12:00:00');
INSERT INTO project_tasks (project_id, title, priority, status, deadline) VALUES (1, 'Data Import', 2, 'IN_PROGRESS', '2023-03-01 12:00:00');
INSERT INTO project_tasks (project_id, title, priority, status, deadline) VALUES (2, 'Market Research', 3, 'TODO', '2023-08-01 12:00:00');
INSERT INTO project_tasks (project_id, title, priority, status, deadline) VALUES (2, 'Ad Creative', 1, 'TODO', '2023-09-01 12:00:00');
INSERT INTO project_members (user_id, project_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (user_id, project_id, role_name) VALUES (2, 2, 'Analyst');
ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(100);
UPDATE users_app SET bio = 'System administrator' WHERE username = 'admin_user';
UPDATE projects SET progress_pct = 50 WHERE project_name = 'Core Migration';
UPDATE company_departments SET manager_name = 'Alice Smith' WHERE dept_name = 'Engineering';
UPDATE company_departments SET manager_name = 'Bob Jones' WHERE dept_name = 'Marketing';
UPDATE project_tasks SET status = 'DONE' WHERE title = 'Market Research';
INSERT INTO users_app (username, email) VALUES ('test_user_01', 't1@example.com');
INSERT INTO users_app (username, email) VALUES ('test_user_02', 't2@example.com');
INSERT INTO users_app (username, email) VALUES ('test_user_03', 't3@example.com');
INSERT INTO users_app (username, email) VALUES ('test_user_04', 't4@example.com');
INSERT INTO users_app (username, email) VALUES ('test_user_05', 't5@example.com');
INSERT INTO users_app (username, email) VALUES ('test_user_06', 't6@example.com');
INSERT INTO users_app (username, email) VALUES ('test_user_07', 't7@example.com');
INSERT INTO users_app (username, email) VALUES ('test_user_08', 't8@example.com');
INSERT INTO users_app (username, email) VALUES ('test_user_09', 't9@example.com');
INSERT INTO users_app (username, email) VALUES ('test_user_10', 't10@example.com');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Task A', 1, 'TODO');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Task B', 2, 'TODO');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Task C', 3, 'TODO');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Task D', 4, 'TODO');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Task E', 5, 'TODO');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (2, 'Task F', 1, 'TODO');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (2, 'Task G', 2, 'TODO');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (2, 'Task H', 3, 'TODO');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (2, 'Task I', 4, 'TODO');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (2, 'Task J', 5, 'TODO');