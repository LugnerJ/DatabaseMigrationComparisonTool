DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    meta_data TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned',
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Research', 'RND', 750000.00);
INSERT INTO departments (name, code, budget) VALUES ('Design', 'DSN', 200000.00);
INSERT INTO departments (name, code, budget) VALUES ('Operations', 'OPS', 400000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 300000.00);

INSERT INTO users (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('dave', 'dave@company.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('eve', 'eve@company.com', 4);

INSERT INTO projects (title, description, status) VALUES ('System Migration', 'Migrate all legacy data', 'active');
INSERT INTO projects (title, description, status) VALUES ('Frontend Redesign', 'Update UI components', 'planned');
INSERT INTO projects (title, description, status) VALUES ('Market Analysis', 'Research new demographics', 'active');
INSERT INTO projects (title, description, status) VALUES ('API Optimization', 'Improve response time', 'planned');
INSERT INTO projects (title, description, status) VALUES ('Security Audit', 'Review internal protocols', 'active');

INSERT INTO project_milestones (project_id, title, target_date) VALUES (1, 'Data Backup', '2024-01-01');
INSERT INTO project_milestones (project_id, title, target_date) VALUES (1, 'Schema Mapping', '2024-02-01');
INSERT INTO project_milestones (project_id, title, target_date) VALUES (2, 'Design Mockups', '2024-03-01');
INSERT INTO project_milestones (project_id, title, target_date) VALUES (3, 'Data Collection', '2024-04-01');
INSERT INTO project_milestones (project_id, title, target_date) VALUES (5, 'Initial Scan', '2024-05-01');

INSERT INTO project_tasks (milestone_id, title, priority) VALUES (1, 'Export Production DB', 10);
INSERT INTO project_tasks (milestone_id, title, priority) VALUES (1, 'Verify Checksums', 8);
INSERT INTO project_tasks (milestone_id, title, priority) VALUES (2, 'Normalize Columns', 7);
INSERT INTO project_tasks (milestone_id, title, priority) VALUES (3, 'Select Color Palette', 5);
INSERT INTO project_tasks (milestone_id, title, priority) VALUES (4, 'Survey Users', 6);
INSERT INTO project_tasks (milestone_id, title, priority) VALUES (5, 'Run Vulnerability Scan', 9);
INSERT INTO project_tasks (milestone_id, title, priority) VALUES (5, 'Generate Report', 8);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started migration.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Still running.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (6, 3, 'Found several issues.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (7, 3, 'Drafting findings.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 4, 'Waiting for response.');

ALTER TABLE users ADD COLUMN age INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN location_code VARCHAR(5);
ALTER TABLE project_milestones ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER REFERENCES users(id);

UPDATE users SET age = 30 WHERE username = 'alice';
UPDATE users SET age = 28 WHERE username = 'bob';
UPDATE users SET age = 35 WHERE username = 'charlie';
UPDATE users SET age = 42 WHERE username = 'dave';
UPDATE users SET age = 25 WHERE username = 'eve';

UPDATE projects SET priority_level = 1 WHERE status = 'active';
UPDATE projects SET priority_level = 2 WHERE status = 'planned';

UPDATE project_milestones SET estimated_hours = 40.00 WHERE id = 1;
UPDATE project_milestones SET estimated_hours = 80.50 WHERE id = 2;
UPDATE project_milestones SET estimated_hours = 120.00 WHERE id = 3;
UPDATE project_milestones SET estimated_hours = 20.00 WHERE id = 4;
UPDATE project_milestones SET estimated_hours = 60.00 WHERE id = 5;

UPDATE project_tasks SET due_date = '2024-01-10' WHERE id = 1;
UPDATE project_tasks SET due_date = '2024-01-15' WHERE id = 2;
UPDATE project_tasks SET due_date = '2024-02-15' WHERE id = 3;
UPDATE project_tasks SET due_date = '2024-03-15' WHERE id = 4;
UPDATE project_tasks SET due_date = '2024-04-15' WHERE id = 5;
UPDATE project_tasks SET due_date = '2024-05-15' WHERE id = 6;
UPDATE project_tasks SET due_date = '2024-05-20' WHERE id = 7;

UPDATE task_comments SET is_pinned = TRUE WHERE id = 1;
UPDATE task_comments SET is_pinned = TRUE WHERE id = 6;