DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(id),
    priority INT DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES users(id),
    deadline TIMESTAMP,
    complexity_level INT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    comment_body TEXT,
    author_id INT REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Data Science', 300000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 400000.00, 'Building E');

INSERT INTO users (username, email, department_id, is_admin) VALUES ('admin_user', 'admin@org.com', 1, TRUE);
INSERT INTO users (username, email, department_id) VALUES ('dev_one', 'dev1@org.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('dev_two', 'dev2@org.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('data_one', 'data1@org.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('data_two', 'data2@org.com', 2);

INSERT INTO projects (project_name, department_id, priority) VALUES ('Core System Upgrade', 1, 1);
INSERT INTO projects (project_name, department_id, priority) VALUES ('Data Warehouse Migration', 2, 2);
INSERT INTO projects (project_name, department_id, priority) VALUES ('Cloud Infra Setup', 1, 1);

INSERT INTO tasks (project_id, title, assigned_to, complexity_level) VALUES (1, 'Database Indexing', 2, 5);
INSERT INTO tasks (project_id, title, assigned_to, complexity_level) VALUES (1, 'API Refactoring', 3, 8);
INSERT INTO tasks (project_id, title, assigned_to, complexity_level) VALUES (2, 'ETL Scripting', 4, 7);
INSERT INTO tasks (project_id, title, assigned_to, complexity_level) VALUES (2, 'Data Modeling', 5, 9);

INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (1, 'Optimization is underway', 2);
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (2, 'Need more resources', 3);
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (3, 'Pipeline is failing', 4);
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (4, 'Schema update approved', 5);

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 3, 'Backend Dev');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 4, 'Data Engineer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 5, 'Analyst');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimation_hours INT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(500);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);