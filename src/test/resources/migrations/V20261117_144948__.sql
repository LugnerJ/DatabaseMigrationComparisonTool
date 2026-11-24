DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    birth_date DATE,
    department VARCHAR(50),
    office_location VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 0,
    owner_id INTEGER REFERENCES users(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(5, 1),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    edit_count INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, user_id)
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
ALTER TABLE users ADD COLUMN IF NOT EXISTS external_id VARCHAR(50);
ALTER TABLE users ADD COLUMN IF NOT EXISTS timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags TEXT[];
ALTER TABLE projects ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS progress INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code VARCHAR(10);
ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN name SET DATA TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(250);
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (name, start_date, budget) VALUES ('Migration Project', '2023-01-01', 50000.00);
INSERT INTO projects (name, start_date, budget) VALUES ('Security Audit', '2023-02-01', 10000.00);
INSERT INTO projects (name, start_date, budget) VALUES ('Data Cleanup', '2023-03-01', 5000.00);
INSERT INTO projects (name, start_date, budget) VALUES ('Cloud Migration', '2023-04-01', 100000.00);
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Setup Database');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Schema Migration');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'User Roles Setup');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Scan Ports');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Check Logs');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Backup Files');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Delete Old Data');
INSERT INTO project_tasks (project_id, title) VALUES (4, 'Select Provider');
INSERT INTO project_tasks (project_id, title) VALUES (4, 'Deploy Infrastructure');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial setup started');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Schema is ready for review');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 1, 'Access permissions applied');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 1, 'Port scan initiated');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 1, 'Logs exported successfully');
INSERT INTO task_comments (task_id, author_id, content) VALUES (6, 1, 'Full backup completed');
INSERT INTO task_comments (task_id, author_id, content) VALUES (7, 1, 'Cleanup process started');
INSERT INTO task_comments (task_id, author_id, content) VALUES (8, 1, 'Evaluation of AWS and GCP');
INSERT INTO task_comments (task_id, author_id, content) VALUES (9, 1, 'Infrastructure as code ready');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 1, 'Security Specialist');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (3, 1, 'Database Admin');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (4, 1, 'Cloud Architect');
UPDATE project_tasks SET status = 'in-progress' WHERE id = 1;
UPDATE project_tasks SET status = 'completed' WHERE id = 2;
UPDATE project_tasks SET status = 'pending' WHERE id = 3;
UPDATE project_tasks SET status = 'in-progress' WHERE id = 4;
UPDATE project_tasks SET status = 'completed' WHERE id = 5;
UPDATE project_tasks SET status = 'completed' WHERE id = 6;
UPDATE project_tasks SET status = 'pending' WHERE id = 7;
UPDATE project_tasks SET status = 'in-progress' WHERE id = 8;
UPDATE project_tasks SET status = 'pending' WHERE id = 9;
UPDATE projects SET status = 'active' WHERE id = 1;
UPDATE projects SET status = 'active' WHERE id = 2;
UPDATE projects SET status = 'completed' WHERE id = 3;
UPDATE projects SET status = 'active' WHERE id = 4;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_handle VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS authentication_token VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE users ALTER COLUMN email SET DATA TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN description SET DATA TYPE TEXT;
ALTER TABLE task_comments ALTER COLUMN content SET DATA TYPE TEXT;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE project_assignments ALTER COLUMN role SET DEFAULT 'member';
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (1, 'Admin', 'User', 'IT');