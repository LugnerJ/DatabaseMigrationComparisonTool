DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP,
    role_level INTEGER DEFAULT 1,
    preferences TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority INTEGER DEFAULT 3,
    status VARCHAR(50) DEFAULT 'planned',
    tags TEXT[]
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER DEFAULT 0,
    difficulty_score INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    reply_to_id INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    allocation_percentage INTEGER DEFAULT 100
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE task_comments ADD COLUMN modified_at TIMESTAMP;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN note TEXT;

INSERT INTO departments (name, code, budget, manager_name) VALUES ('Engineering', 'ENG', 500000.00, 'Alice Smith');
INSERT INTO departments (name, code, budget, manager_name) VALUES ('Marketing', 'MKT', 250000.00, 'Bob Jones');
INSERT INTO users (username, email, department_id, role_level) VALUES ('admin_user', 'admin@company.com', 1, 10);
INSERT INTO users (username, email, department_id, role_level) VALUES ('jdoe', 'jdoe@company.com', 2, 5);
INSERT INTO projects (name, department_id, priority, tags) VALUES ('Cloud Migration', 1, 1, ARRAY['cloud', 'aws', 'migration']);
INSERT INTO projects (name, department_id, priority, tags) VALUES ('Q4 Campaign', 2, 2, ARRAY['marketing', 'q4', 'sales']);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Refactor Auth Module', 1, 40);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Design Banners', 2, 20);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting refactor of auth modules today');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'First drafts ready for review');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Contributor');
INSERT INTO project_assignments (project_id, task_id, user_id) VALUES (1, 1, 1);
INSERT INTO project_assignments (project_id, task_id, user_id) VALUES (2, 2, 2);

UPDATE users SET phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE users SET phone_number = '555-0102' WHERE username = 'jdoe';
UPDATE projects SET progress_percentage = 10 WHERE id = 1;
UPDATE projects SET progress_percentage = 25 WHERE id = 2;
UPDATE project_tasks SET priority_level = 'high' WHERE id = 1;
UPDATE project_tasks SET priority_level = 'low' WHERE id = 2;
UPDATE departments SET internal_notes = 'High priority' WHERE code = 'ENG';
UPDATE departments SET internal_notes = 'Standard priority' WHERE code = 'MKT';
UPDATE task_comments SET modified_at = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE project_members SET security_clearance = 5 WHERE user_id = 1;
UPDATE project_members SET security_clearance = 2 WHERE user_id = 2;
UPDATE project_assignments SET note = 'Primary focus' WHERE task_id = 1;
UPDATE project_assignments SET note = 'Side project' WHERE task_id = 2;
UPDATE users SET preferences = 'dark_mode' WHERE id = 1;
UPDATE users SET preferences = 'light_mode' WHERE id = 2;
UPDATE projects SET status = 'in-progress' WHERE id = 1;
UPDATE projects SET status = 'active' WHERE id = 2;
UPDATE project_tasks SET description = 'Rewrite login flow using OIDC' WHERE id = 1;
UPDATE project_tasks SET description = 'Prepare banner set for holiday sale' WHERE id = 2;