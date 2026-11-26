DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    department TEXT,
    full_name TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1,
    description TEXT,
    created_by INTEGER REFERENCES users(user_id),
    status TEXT DEFAULT 'planned'
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority TEXT,
    notes TEXT
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title TEXT,
    joined_at DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager;
GRANT SELECT ON TABLE users TO data_analyst;
GRANT SELECT ON TABLE projects TO data_analyst;
GRANT SELECT ON TABLE tasks TO data_analyst;
GRANT SELECT ON TABLE task_assignments TO data_analyst;
GRANT SELECT ON TABLE project_members TO data_analyst;
INSERT INTO users (username, email, full_name, department) VALUES ('admin_user', 'admin@example.com', 'System Admin', 'IT');
INSERT INTO projects (project_name, budget, created_by) VALUES ('Database Migration Project', 50000.00, 1);
INSERT INTO tasks (project_id, task_name, estimated_hours) VALUES (1, 'Initial Schema Design', 20);
INSERT INTO tasks (project_id, task_name, estimated_hours) VALUES (1, 'Data Validation', 40);
INSERT INTO tasks (project_id, task_name, estimated_hours) VALUES (1, 'Performance Tuning', 15);
INSERT INTO tasks (project_id, task_name, estimated_hours) VALUES (1, 'Index Optimization', 10);
INSERT INTO tasks (project_id, task_name, estimated_hours) VALUES (1, 'Security Review', 25);
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 1, 'Lead Architect');
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE task_assignments ADD COLUMN comment TEXT;
INSERT INTO users (username, email, full_name) SELECT 'user_' || i, 'user_' || i || '@test.com', 'Name ' || i FROM generate_series(2, 50) s(i);
INSERT INTO tasks (project_id, task_name, estimated_hours) SELECT 1, 'Bulk Task ' || i, (i % 10) + 1 FROM generate_series(1, 100) s(i);
UPDATE tasks SET completed = TRUE WHERE task_id % 5 = 0;
UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE users SET department = 'Engineering' WHERE user_id > 1 AND user_id <= 25;
UPDATE users SET department = 'Operations' WHERE user_id > 25;
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE tasks ADD COLUMN verifier_id INTEGER REFERENCES users(user_id);
ALTER TABLE task_assignments ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES users(user_id);