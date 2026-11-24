DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    manager_id INTEGER REFERENCES users_auth(user_id),
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users_auth(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_auth(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (dept_name, dept_code) VALUES ('Finance', 'FIN');
INSERT INTO departments (dept_name, dept_code) VALUES ('Operations', 'OPS');

INSERT INTO users_auth (username, password_hash, email, dept_id) VALUES ('alice_eng', 'hashed_pass_1', 'alice@company.com', 1);
INSERT INTO users_auth (username, password_hash, email, dept_id) VALUES ('bob_mkt', 'hashed_pass_2', 'bob@company.com', 2);
INSERT INTO users_auth (username, password_hash, email, dept_id) VALUES ('charlie_hr', 'hashed_pass_3', 'charlie@company.com', 3);
INSERT INTO users_auth (username, password_hash, email, dept_id) VALUES ('diana_fin', 'hashed_pass_4', 'diana@company.com', 4);
INSERT INTO users_auth (username, password_hash, email, dept_id) VALUES ('edward_ops', 'hashed_pass_5', 'edward@company.com', 5);

INSERT INTO projects (project_name, manager_id, start_date, budget) VALUES ('Migration Alpha', 1, '2023-01-01', 50000.00);
INSERT INTO projects (project_name, manager_id, start_date, budget) VALUES ('Campaign Beta', 2, '2023-02-01', 25000.00);
INSERT INTO projects (project_name, manager_id, start_date, budget) VALUES ('Hiring Drive', 3, '2023-03-01', 10000.00);

INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup DB', 'Initialize PostgreSQL 16 cluster', 1, 1);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Migrate Schema', 'Run migration scripts', 2, 1);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'Design Banners', 'Create visual assets', 1, 2);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (3, 'Interview Candidates', 'Screen applicants', 1, 3);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Database setup is underway.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Waiting for production access.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 2, 'Design review scheduled.');

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20) DEFAULT 'NONE';
ALTER TABLE users_auth ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_center_id INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER DEFAULT 0;

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 5, 'Contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 3, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 4, 'Support');

INSERT INTO project_assignments (project_id, task_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, task_id) VALUES (2, 3);
INSERT INTO project_assignments (project_id, task_id) VALUES (3, 4);

UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE projects SET status = 'active' WHERE project_id = 2;
UPDATE projects SET status = 'active' WHERE project_id = 3;

UPDATE users_auth SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE users_auth SET last_login = CURRENT_TIMESTAMP WHERE user_id = 2;
UPDATE users_auth SET last_login = CURRENT_TIMESTAMP WHERE user_id = 3;

UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE task_id = 1;
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '14 days' WHERE task_id = 2;
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '21 days' WHERE task_id = 3;
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '30 days' WHERE task_id = 4;