DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS editor_user;
DROP ROLE IF EXISTS viewer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 0,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(id)
);

CREATE TABLE task_history (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    changed_by INTEGER REFERENCES users(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE editor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE viewer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO editor_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO viewer_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO editor_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO viewer_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Research', 'RND');
INSERT INTO departments (name, code) VALUES ('IT', 'ITP');
INSERT INTO departments (name, code) VALUES ('Legal', 'LGL');
INSERT INTO departments (name, code) VALUES ('Support', 'SPT');

INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_mark', 'bob@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('charlie_sales', 'charlie@company.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('dave_hr', 'dave@company.com', 4);
INSERT INTO users (username, email, department_id) VALUES ('eve_fin', 'eve@company.com', 5);
INSERT INTO users (username, email, department_id) VALUES ('frank_ops', 'frank@company.com', 6);
INSERT INTO users (username, email, department_id) VALUES ('grace_rnd', 'grace@company.com', 7);
INSERT INTO users (username, email, department_id) VALUES ('heidi_it', 'heidi@company.com', 8);
INSERT INTO users (username, email, department_id) VALUES ('ivan_lgl', 'ivan@company.com', 9);
INSERT INTO users (username, email, department_id) VALUES ('judy_spt', 'judy@company.com', 10);

INSERT INTO projects (title, budget, owner_id) VALUES ('Alpha Phase', 100000.00, 1);
INSERT INTO projects (title, budget, owner_id) VALUES ('Beta Phase', 250000.00, 2);
INSERT INTO projects (title, budget, owner_id) VALUES ('Gamma Phase', 50000.00, 3);
INSERT INTO projects (title, budget, owner_id) VALUES ('Delta Phase', 75000.00, 4);
INSERT INTO projects (title, budget, owner_id) VALUES ('Epsilon Phase', 300000.00, 5);

INSERT INTO tasks (project_id, title, status, assigned_to) VALUES (1, 'Setup DB', 'Done', 1);
INSERT INTO tasks (project_id, title, status, assigned_to) VALUES (1, 'Create Schema', 'In Progress', 1);
INSERT INTO tasks (project_id, title, status, assigned_to) VALUES (2, 'Ad Campaign', 'Pending', 2);
INSERT INTO tasks (project_id, title, status, assigned_to) VALUES (3, 'Leads Review', 'Pending', 3);
INSERT INTO tasks (project_id, title, status, assigned_to) VALUES (4, 'Hiring Sprint', 'Done', 4);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Migration complete');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Good job');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Still working on constraints');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Waiting for budget approval');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 3, 'High priority');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Dev');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Manager');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 3, 'Sales Lead');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (4, 4, 'HR Specialist');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (5, 5, 'Finance Lead');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE task_history ADD COLUMN summary VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN due_date DATE;