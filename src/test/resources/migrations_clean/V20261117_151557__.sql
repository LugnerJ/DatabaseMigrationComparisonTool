DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    code VARCHAR(10) NOT NULL UNIQUE,
    manager_id INTEGER REFERENCES users(id),
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    created_by INTEGER REFERENCES users(id),
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    access_level VARCHAR(20) DEFAULT 'read'
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
INSERT INTO users (username, email, full_name) VALUES ('admin_sys', 'admin@corp.internal', 'System Administrator');
INSERT INTO departments (name, code, manager_id) VALUES ('Engineering', 'ENG', 1);
INSERT INTO projects (name, department_id, status) VALUES ('Migration Alpha', 1, 'in_progress');
INSERT INTO tasks (project_id, title, created_by, status) VALUES (1, 'Initial Schema setup', 1, 'done');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration executed successfully.');
INSERT INTO project_assignments (project_id, user_id, access_level) VALUES (1, 1, 'admin');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN configuration_data TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE tasks ADD COLUMN labels TEXT[];
INSERT INTO users (username, email, full_name, bio) VALUES ('jdoe', 'jdoe@corp.internal', 'John Doe', 'Senior Developer');
INSERT INTO users (username, email, full_name, bio) VALUES ('asmith', 'asmith@corp.internal', 'Alice Smith', 'Product Manager');
INSERT INTO task_assignments (task_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');
UPDATE tasks SET description = 'Complete the schema architecture for version 2.0' WHERE id = 1;
UPDATE projects SET status = 'active' WHERE id = 1;
UPDATE users SET preferred_language = 'en-US' WHERE id = 1;
UPDATE users SET timezone = 'UTC' WHERE id = 1;
UPDATE departments SET office_location = 'Building A, Floor 2' WHERE id = 1;
CREATE TABLE logs_audit (log_id SERIAL, table_name VARCHAR(100), action VARCHAR(20), executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP);
INSERT INTO logs_audit (table_name, action) VALUES ('users', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('projects', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('tasks', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('departments', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('project_assignments', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('task_assignments', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('task_comments', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('users', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('projects', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('tasks', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('departments', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('project_assignments', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('task_assignments', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('task_comments', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('users', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('projects', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('tasks', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('departments', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('project_assignments', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('task_assignments', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('task_comments', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('users', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('projects', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('tasks', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('departments', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('project_assignments', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('task_assignments', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('task_comments', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('users', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('projects', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('tasks', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('departments', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('project_assignments', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('task_assignments', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('task_comments', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('users', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('projects', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('tasks', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('departments', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('project_assignments', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('task_assignments', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('task_comments', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('users', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('projects', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('tasks', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('departments', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('project_assignments', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('task_assignments', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('task_comments', 'INSERT');
INSERT INTO logs_audit (table_name, action) VALUES ('users', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('projects', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('tasks', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('departments', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('project_assignments', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('task_assignments', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('task_comments', 'UPDATE');
INSERT INTO logs_audit (table_name, action) VALUES ('users', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('projects', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('tasks', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('departments', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('project_assignments', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('task_assignments', 'DELETE');
INSERT INTO logs_audit (table_name, action) VALUES ('task_comments', 'DELETE');