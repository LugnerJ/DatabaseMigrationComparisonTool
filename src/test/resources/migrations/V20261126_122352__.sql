DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    user_metadata TEXT,
    department VARCHAR(100),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(user_id),
    priority INTEGER,
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    complexity_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    dependency_task_id INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER,
    notifications_enabled BOOLEAN DEFAULT TRUE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN lock_status VARCHAR(20) DEFAULT 'unlocked';
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE users ADD COLUMN time_zone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN daily_digest_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN meeting_preference VARCHAR(50);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
INSERT INTO users (username, email, department, job_title) VALUES ('admin', 'admin@corp.com', 'IT', 'Administrator');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Alpha', 50000.00, 'In Progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Beta', 75000.00, 'Planning');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Gamma', 120000.00, 'Active');
INSERT INTO tasks (title, status, complexity_score) VALUES ('Initial Setup', 'Done', 5);
INSERT INTO tasks (title, status, complexity_score) VALUES ('Database Migration', 'In Progress', 8);
INSERT INTO tasks (title, status, complexity_score) VALUES ('Frontend Boilerplate', 'Open', 3);
INSERT INTO tasks (title, status, complexity_score) VALUES ('User Auth Service', 'Open', 7);
INSERT INTO tasks (title, status, complexity_score) VALUES ('Logging Integration', 'Open', 4);
INSERT INTO tasks (title, status, complexity_score) VALUES ('Reporting Dashboard', 'Open', 9);
INSERT INTO project_members (project_id, role) VALUES (1, 'Lead');
INSERT INTO project_members (project_id, role) VALUES (1, 'Developer');
INSERT INTO project_members (project_id, role) VALUES (2, 'Developer');
INSERT INTO project_members (project_id, role) VALUES (3, 'Manager');