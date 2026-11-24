DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reader;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'todo'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;

GRANT SELECT ON TABLE departments TO app_reader;
GRANT SELECT ON TABLE users TO app_reader;
GRANT SELECT ON TABLE projects TO app_reader;
GRANT SELECT ON TABLE tasks TO app_reader;
GRANT SELECT ON TABLE task_comments TO app_reader;
GRANT SELECT ON TABLE project_assignments TO app_reader;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('HR', 'HRM');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');

INSERT INTO users (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob', 'bob@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('dave', 'dave@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('eve', 'eve@company.com', 4);

INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Alpha', 50000.00, '2023-01-01', 1);
INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Beta', 75000.00, '2023-02-01', 2);
INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Gamma', 120000.00, '2023-03-01', 3);

INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Setup DB', 'Initialize schema', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'API Design', 'Define endpoints', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Ad Campaign', 'Design banners', 3);
INSERT INTO tasks (project_id, title, description, priority) VALUES (3, 'Audit', 'Review accounts', 1);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started work');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 4, 'API ready');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'Pending approval');

INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 4, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 2, 'Manager');

ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN assigned_at DATE DEFAULT CURRENT_DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);