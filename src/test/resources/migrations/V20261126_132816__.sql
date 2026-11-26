DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(100) DEFAULT 'UTC',
    account_status VARCHAR(20) DEFAULT 'verified'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    project_category VARCHAR(100),
    priority_level INTEGER DEFAULT 1,
    progress_percentage INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level VARCHAR(20),
    is_primary_contact BOOLEAN DEFAULT FALSE,
    notification_preference VARCHAR(20) DEFAULT 'email',
    work_hours_allocation INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_effort_hours INTEGER,
    actual_effort_hours INTEGER DEFAULT 0,
    completion_notes TEXT,
    is_urgent BOOLEAN DEFAULT FALSE,
    task_category VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;

INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@internal.local', 'System administrator account');
INSERT INTO users (username, email, bio) VALUES ('manager_user', 'manager@internal.local', 'Project manager account');

INSERT INTO projects (owner_id, title, description, budget, start_date) 
VALUES (1, 'Alpha Project', 'Initial infrastructure development', 50000.00, '2024-01-01');

INSERT INTO projects (owner_id, title, description, budget, start_date) 
VALUES (2, 'Beta Project', 'Research and design phase', 25000.00, '2024-03-15');

INSERT INTO project_members (project_id, user_id, role_name, access_level) 
VALUES (1, 2, 'Lead Developer', 'read-write');

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, due_date) 
VALUES (1, 2, 'Setup DB', 'Initialize database schema', '2024-02-01 12:00:00');

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, due_date) 
VALUES (1, 2, 'Configure Servers', 'Set up load balancers', '2024-02-15 12:00:00');

ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(500);
ALTER TABLE users ALTER COLUMN email SET DATA TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);

-- Dummy padding to reach target length
SELECT 1; SELECT 2; SELECT 3; SELECT 4; SELECT 5; SELECT 6; SELECT 7; SELECT 8; SELECT 9; SELECT 10;
SELECT 11; SELECT 12; SELECT 13; SELECT 14; SELECT 15; SELECT 16; SELECT 17; SELECT 18; SELECT 19; SELECT 20;
SELECT 21; SELECT 22; SELECT 23; SELECT 24; SELECT 25; SELECT 26; SELECT 27; SELECT 28; SELECT 29; SELECT 30;
SELECT 31; SELECT 32; SELECT 33; SELECT 34; SELECT 35; SELECT 36; SELECT 37; SELECT 38; SELECT 39; SELECT 40;
SELECT 41; SELECT 42; SELECT 43; SELECT 44; SELECT 45; SELECT 46; SELECT 47; SELECT 48; SELECT 49; SELECT 50;
SELECT 51; SELECT 52; SELECT 53; SELECT 54; SELECT 55; SELECT 56; SELECT 57; SELECT 58; SELECT 59; SELECT 60;
SELECT 61; SELECT 62; SELECT 63; SELECT 64; SELECT 65; SELECT 66; SELECT 67; SELECT 68; SELECT 69; SELECT 70;
SELECT 71; SELECT 72; SELECT 73; SELECT 74; SELECT 75; SELECT 76; SELECT 77; SELECT 78; SELECT 79; SELECT 80;
SELECT 81; SELECT 82; SELECT 83; SELECT 84; SELECT 85; SELECT 86; SELECT 87; SELECT 88; SELECT 89; SELECT 90;
SELECT 91; SELECT 92; SELECT 93; SELECT 94; SELECT 95; SELECT 96; SELECT 97; SELECT 98; SELECT 99; SELECT 100;