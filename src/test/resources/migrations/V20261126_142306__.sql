DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_user;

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
    password_hash VARCHAR(255) DEFAULT 'iAmAHighlySecure!Password!1',
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_manager;

GRANT SELECT ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT ON task_comments TO app_user;
GRANT SELECT ON projects TO app_user;

ALTER TABLE users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN IF NOT EXISTS biography TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS status VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS location VARCHAR(255);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS head_id INTEGER REFERENCES users(id);

INSERT INTO departments (name, code, location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, location) VALUES ('Human Resources', 'HR', 'Building B');
INSERT INTO departments (name, code, location) VALUES ('Marketing', 'MKT', 'Building C');
INSERT INTO departments (name, code, location) VALUES ('Sales', 'SLS', 'Building D');
INSERT INTO departments (name, code, location) VALUES ('Finance', 'FIN', 'Building E');

INSERT INTO users (username, email, department_id) VALUES ('admin', 'admin@corp.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('alice', 'alice@corp.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob', 'bob@corp.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('charlie', 'charlie@corp.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('diana', 'diana@corp.com', 4);

INSERT INTO projects (title, description, budget, manager_id, status) VALUES ('Cloud Migration', 'Migrate legacy systems', 50000.00, 1, 'active');
INSERT INTO projects (title, description, budget, manager_id, status) VALUES ('AI Initiative', 'Develop ML modules', 75000.00, 2, 'planned');
INSERT INTO projects (title, description, budget, manager_id, status) VALUES ('Mobile App', 'Launch iOS and Android', 120000.00, 1, 'active');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (1, 'Set up AWS', 2, 1, 40);
INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (1, 'Data Migration', 2, 2, 80);
INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (2, 'Model Training', 3, 1, 120);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Starting initial setup');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'AWS infrastructure ready');

INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 3, 'Data Scientist');

ALTER TABLE projects ADD COLUMN IF NOT EXISTS metadata_json VARCHAR(1000);
ALTER TABLE users ADD COLUMN IF NOT EXISTS profile_color VARCHAR(10);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS budget_cap NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS active BOOLEAN DEFAULT TRUE;

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, operation) VALUES ('users', 'init');
INSERT INTO audit_log (table_name, operation) VALUES ('projects', 'init');
INSERT INTO audit_log (table_name, operation) VALUES ('tasks', 'init');