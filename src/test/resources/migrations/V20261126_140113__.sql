DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    department_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    join_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    post_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_allocated INTEGER,
    role_description TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);

INSERT INTO users (username, email, role, department_id) VALUES ('alice_dev', 'alice@company.com', 'Developer', 1);
INSERT INTO users (username, email, role, department_id) VALUES ('bob_mkt', 'bob@company.com', 'Manager', 2);

INSERT INTO projects (name, start_date, manager_id) VALUES ('Migration Alpha', '2023-01-01', 1);
INSERT INTO projects (name, start_date, manager_id) VALUES ('Campaign Beta', '2023-02-01', 2);

INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup DB', 'Initialize base schema', 1, 1);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Add Indexes', 'Optimize queries', 2, 1);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'Design Assets', 'Create graphics', 1, 2);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Database initialization complete.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting indexes implementation.');

INSERT INTO project_assignments (project_id, user_id, hours_allocated, role_description) VALUES (1, 1, 40, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, hours_allocated, role_description) VALUES (2, 2, 20, 'Project Lead');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE team_members ADD COLUMN designation VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'alice_dev';
UPDATE departments SET location = 'New York' WHERE name = 'Engineering';
UPDATE projects SET status = 'In Progress' WHERE name = 'Migration Alpha';
UPDATE tasks SET due_date = '2023-12-31' WHERE priority = 1;

COMMIT;