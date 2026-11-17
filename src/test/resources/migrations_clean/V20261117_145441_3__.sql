DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS guest_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(255),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO guest_user;
GRANT SELECT ON projects TO guest_user;
GRANT SELECT ON tasks TO guest_user;

INSERT INTO users (username, email, role) VALUES ('admin', 'admin@sys.local', 'admin');
INSERT INTO users (username, email, role) VALUES ('manager_one', 'manager@sys.local', 'manager');
INSERT INTO projects (project_name, description, budget, manager_id) VALUES ('Alpha', 'Core infrastructure', 50000.00, 2);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Setup DB', 10);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Initial migration performed');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);

ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN attachments_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN reported_by INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN encrypted_flag BOOLEAN DEFAULT FALSE;

ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN reporting_line INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_location VARCHAR(100);

INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@sys.local');
INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@sys.local');
INSERT INTO users (username, email) VALUES ('dev_three', 'dev3@sys.local');
INSERT INTO users (username, email) VALUES ('dev_four', 'dev4@sys.local');
INSERT INTO users (username, email) VALUES ('dev_five', 'dev5@sys.local');

INSERT INTO tasks (title, priority, complexity_score) VALUES ('Refactor DB', 5, 8);
INSERT INTO tasks (title, priority, complexity_score) VALUES ('Update Docs', 2, 2);
INSERT INTO tasks (title, priority, complexity_score) VALUES ('CI/CD Setup', 9, 7);
INSERT INTO tasks (title, priority, complexity_score) VALUES ('Unit Tests', 4, 5);
INSERT INTO tasks (title, priority, complexity_score) VALUES ('Security Audit', 10, 9);

INSERT INTO projects (project_name, budget, status) VALUES ('Beta', 12000.00, 'in-progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Gamma', 8500.00, 'on-hold');
INSERT INTO projects (project_name, budget, status) VALUES ('Delta', 45000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Epsilon', 22000.00, 'planned');
INSERT INTO projects (project_name, budget, status) VALUES ('Zeta', 99000.00, 'active');