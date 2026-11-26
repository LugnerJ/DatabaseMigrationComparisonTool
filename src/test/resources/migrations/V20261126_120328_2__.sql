DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_user;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft'
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);
INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@example.com', 'System Administrator');
INSERT INTO projects (owner_id, name, budget, status) VALUES (1, 'Alpha', 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Setup DB', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Migrate Data', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Configure Auth', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Write Tests', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Deploy App', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Review Code', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Bug Fixes', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Documentation', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Clean Up', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Finalize', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Backup', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'User Training', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Security Audit', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Log Rotation', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Cleanup Temp', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Update Libs', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Optimize Queries', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Setup CI', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Code Style', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Final Review', 3);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER DEFAULT 1;
ALTER TABLE users ALTER COLUMN bio SET DEFAULT 'No bio provided';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planning';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN name TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN title TYPE VARCHAR(200);
ALTER TABLE users RENAME COLUMN preferences TO settings;
ALTER TABLE projects RENAME COLUMN budget TO funding;
ALTER TABLE project_tasks RENAME COLUMN notes TO remarks;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE users ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE projects ALTER COLUMN category SET DEFAULT 'General';
ALTER TABLE project_tasks ALTER COLUMN environment SET DEFAULT 'Production';
ALTER TABLE users ALTER COLUMN settings TYPE TEXT;
ALTER TABLE projects ALTER COLUMN funding TYPE NUMERIC(18, 2);
ALTER TABLE project_tasks ALTER COLUMN difficulty_rating SET DEFAULT 1;
ALTER TABLE users ADD COLUMN external_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(500);
ALTER TABLE users ALTER COLUMN external_id SET DEFAULT 'N/A';
ALTER TABLE projects ALTER COLUMN tags SET DEFAULT 'None';
ALTER TABLE project_tasks ALTER COLUMN tags SET DEFAULT 'None';
ALTER TABLE users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN due_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ALTER COLUMN last_updated SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN version_number SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN difficulty_rating SET DEFAULT 1;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50) DEFAULT 'Pending';
ALTER TABLE users ALTER COLUMN middle_name SET DEFAULT 'None';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN review_status SET DEFAULT 'Pending';
ALTER TABLE users ALTER COLUMN phone_number TYPE VARCHAR(30);
ALTER TABLE projects ALTER COLUMN category TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN environment TYPE VARCHAR(100);
ALTER TABLE users RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN description TO details;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN department_id INTEGER;
ALTER TABLE users ALTER COLUMN department SET DEFAULT 'IT';
ALTER TABLE projects ALTER COLUMN department_id SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN department_id SET DEFAULT 0;
ALTER TABLE users ALTER COLUMN settings TYPE TEXT;
ALTER TABLE projects ALTER COLUMN details TYPE TEXT;
ALTER TABLE project_tasks ALTER COLUMN remarks TYPE TEXT;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE users ALTER COLUMN login_attempts SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN is_archived SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN is_urgent SET DEFAULT FALSE;
ALTER TABLE users ALTER COLUMN contact_email TYPE VARCHAR(255);
ALTER TABLE projects ALTER COLUMN details TYPE TEXT;
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(255)