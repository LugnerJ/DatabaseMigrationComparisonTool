DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role VARCHAR(50) DEFAULT 'employee',
    joined_date DATE DEFAULT CURRENT_DATE,
    is_admin BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    created_by INTEGER REFERENCES users(id)
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_task VARCHAR(50)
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
    access_level VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager;
GRANT SELECT, INSERT ON TABLE task_comments TO project_manager;
GRANT SELECT ON TABLE users TO project_manager;

GRANT SELECT ON TABLE projects TO developer_user;
GRANT SELECT, UPDATE ON TABLE tasks TO developer_user;
GRANT SELECT, INSERT ON TABLE task_comments TO developer_user;

INSERT INTO departments (name, code, office_location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, office_location) VALUES ('Marketing', 'MKT', 'Building B');

INSERT INTO users (username, email, department_id, first_name, last_name, role) VALUES ('admin_user', 'admin@company.com', 1, 'John', 'Doe', 'admin');
INSERT INTO users (username, email, department_id, first_name, last_name, role) VALUES ('dev_one', 'dev1@company.com', 1, 'Jane', 'Smith', 'developer');

INSERT INTO projects (title, description, budget, status, manager_id) VALUES ('Core Migration', 'Database architecture overhaul', 50000.00, 'active', 1);

INSERT INTO tasks (project_id, title, description, assigned_to, status, created_by) VALUES (1, 'Setup Schema', 'Define tables', 2, 'in-progress', 1);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Starting the schema migration');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE users ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 5;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE tasks SET complexity_score = 8 WHERE title = 'Setup Schema';
UPDATE projects SET repository_url = 'https://git.company.com/repo' WHERE title = 'Core Migration';

INSERT INTO task_assignments (task_id, user_id, role_in_task) VALUES (1, 2, 'Lead Developer');

INSERT INTO project_assignments (project_id, user_id, access_level) VALUES (1, 2, 'editor');

ALTER TABLE projects ADD COLUMN risk_factor VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE users ADD COLUMN access_key VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN invite_token VARCHAR(100);

-- Finalizing infrastructure
UPDATE departments SET budget_center_code = 'BCC-001', manager_name = 'Sarah Chief' WHERE code = 'ENG';
UPDATE users SET access_key = 'sec-998877' WHERE username = 'admin_user';