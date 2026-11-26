DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_tags;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    cost_center_code INTEGER UNIQUE,
    head_of_department VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    location VARCHAR(100)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary_grade INTEGER,
    hire_date DATE,
    is_manager BOOLEAN DEFAULT FALSE,
    profile_data TEXT,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_user_id INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    edited BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_tags (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    tag_name VARCHAR(50)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_description VARCHAR(100)
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO departments (name, cost_center_code, head_of_department) VALUES ('Engineering', 1001, 'Alice Smith');
INSERT INTO departments (name, cost_center_code, head_of_department) VALUES ('Marketing', 1002, 'Bob Jones');
INSERT INTO departments (name, cost_center_code) VALUES ('Sales', 1003);
INSERT INTO departments (name) VALUES ('Support');
INSERT INTO departments (name) VALUES ('Data');

INSERT INTO users (username, email, department_id, salary_grade) VALUES ('jdoe', 'jdoe@example.com', 1, 5);
INSERT INTO users (username, email, department_id, salary_grade) VALUES ('asmith', 'asmith@example.com', 1, 9);
INSERT INTO users (username, email, department_id, salary_grade) SELECT 'user_' || i, 'user_' || i || '@test.com', 2, 1 FROM generate_series(10, 60) AS i;
INSERT INTO users (username, email) VALUES ('temp_user', 'temp@temp.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@dev.com');
INSERT INTO users (username, email) VALUES ('support_user', 'supp@supp.com');
INSERT INTO users (username, email) VALUES ('analytics_user', 'ana@ana.com');
INSERT INTO users (username, email) VALUES ('data_user', 'data@data.com');

INSERT INTO projects (project_name, budget, start_date) VALUES ('Alpha', 50000.00, '2023-01-01');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Beta', 75000.00, '2023-02-01');
INSERT INTO projects (project_name, budget) VALUES ('Gamma', 10000.00);
INSERT INTO projects (project_name) VALUES ('Delta');
INSERT INTO projects (project_name) VALUES ('Epsilon');

INSERT INTO tasks (project_id, assigned_user_id, title, priority) VALUES (1, 1, 'Database setup', 1);
INSERT INTO tasks (project_id, assigned_user_id, title, priority) VALUES (1, 2, 'API design', 1);
INSERT INTO tasks (project_id, assigned_user_id, title, priority) VALUES (2, 1, 'UX wireframes', 2);
INSERT INTO tasks (project_id, title, priority) SELECT 2, 'Generic Task ' || i, 3 FROM generate_series(1, 60) AS i;

INSERT INTO task_tags (task_id, tag_name) SELECT id, 'general' FROM tasks;
INSERT INTO task_tags (task_id, tag_name) VALUES (1, 'backend');
INSERT INTO task_tags (task_id, tag_name) VALUES (1, 'sql');

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 2, 'Project Manager');
INSERT INTO project_assignments (project_id, user_id) VALUES (3, 53);
INSERT INTO project_assignments (project_id, user_id) VALUES (3, 55);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 57);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Initial commit done');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Waiting for review');
INSERT INTO task_comments (task_id, comment_text) VALUES (47, 'Good work');
INSERT INTO task_comments (task_id, comment_text) VALUES (49, 'Urgent');
INSERT INTO task_comments (task_id, comment_text) VALUES (51, 'Started');

ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(300);
ALTER TABLE tasks ALTER COLUMN title SET DATA TYPE VARCHAR(300)