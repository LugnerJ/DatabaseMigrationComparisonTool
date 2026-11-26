DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    owner_id INTEGER REFERENCES users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 0,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_attachments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    file_path VARCHAR(500) NOT NULL,
    file_type VARCHAR(50),
    uploaded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_attachments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO application_user;
GRANT SELECT ON TABLE departments TO report_user;
GRANT SELECT ON TABLE users TO report_user;
GRANT SELECT ON TABLE projects TO report_user;
GRANT SELECT ON TABLE tasks TO report_user;
GRANT SELECT ON TABLE task_comments TO report_user;
GRANT SELECT ON TABLE task_attachments TO report_user;
GRANT SELECT ON TABLE project_assignments TO report_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO users (username, email, department_id) VALUES ('jdoe', 'jdoe@example.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('asmith', 'asmith@example.com', 2);
INSERT INTO projects (title, description, start_date, owner_id) VALUES ('Alpha', 'Core System', CURRENT_DATE, 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initial Design', 10);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the phase 1');
INSERT INTO task_attachments (task_id, file_path) VALUES (1, '/files/design.pdf');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'jdoe';
UPDATE projects SET status = 'active' WHERE title = 'Alpha';
UPDATE tasks SET completed = TRUE WHERE id = 1;
UPDATE departments SET updated_at = CURRENT_TIMESTAMP WHERE code = 'ENG';
INSERT INTO users (username, email) VALUES ('temp_user_1', 'temp1@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_2', 'temp2@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_3', 'temp3@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_4', 'temp4@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_5', 'temp5@example.com');
UPDATE tasks SET details = 'Long description update for the task to ensure space consumption and metadata growth' WHERE id = 1;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15,2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Review pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Still pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Marking as resolved');
UPDATE departments SET budget_limit = 50000.00 WHERE code = 'ENG';
UPDATE departments SET budget_limit = 10000.00 WHERE code = 'HR';
UPDATE departments SET budget_limit = 25000.00 WHERE code = 'MKT'