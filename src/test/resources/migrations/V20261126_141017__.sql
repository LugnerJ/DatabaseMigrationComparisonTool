DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'draft',
    deadline DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    category_id INTEGER,
    tags TEXT,
    location_region VARCHAR(100),
    department_code VARCHAR(20)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    permissions_mask INTEGER DEFAULT 0
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_level INTEGER DEFAULT 1,
    notes TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE users ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE users ADD COLUMN company_name VARCHAR(255);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE users ADD COLUMN department VARCHAR(100);

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;

INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (owner_id, title, description) VALUES (1, 'Alpha', 'Development of core module');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'DB Schema', 'Write database migration scripts');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'API Design', 'Design endpoints');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Unit Tests', 'Write test cases');

UPDATE users SET account_balance = account_balance + 100 WHERE username = 'admin';
UPDATE projects SET status = 'active' WHERE title = 'Alpha';
UPDATE project_tasks SET status = 'in-progress' WHERE title = 'DB Schema';

SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM project_tasks;

INSERT INTO users (username, email) VALUES ('dev1', 'dev1@example.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'developer');
INSERT INTO project_tasks (project_id, assigned_user_id, title) VALUES (1, 2, 'Implementation');
INSERT INTO project_tasks (project_id, assigned_user_id, title) VALUES (1, 2, 'Documentation');
INSERT INTO project_tasks (project_id, assigned_user_id, title) VALUES (1, 2, 'Refactoring');
INSERT INTO project_tasks (project_id, assigned_user_id, title) VALUES (1, 2, 'CI Setup');
INSERT INTO project_tasks (project_id, assigned_user_id, title) VALUES (1, 2, 'Code Review');

UPDATE projects SET budget = 5000 WHERE title = 'Alpha';
UPDATE project_tasks SET estimated_hours = 10 WHERE status = 'pending';
UPDATE users SET login_count = login_count + 1 WHERE username = 'dev1';

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN archival_date TIMESTAMP;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;