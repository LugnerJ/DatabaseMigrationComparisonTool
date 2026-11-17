DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    bio TEXT,
    profile_picture_url TEXT,
    phone_number VARCHAR(20),
    department VARCHAR(50),
    office_location VARCHAR(100),
    employee_id VARCHAR(50),
    account_status VARCHAR(20) DEFAULT 'active',
    failed_login_attempts INT DEFAULT 0,
    password_hash TEXT NOT NULL
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(250) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    project_manager_id INT REFERENCES users(user_id),
    status VARCHAR(50),
    priority VARCHAR(20),
    category VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_template BOOLEAN DEFAULT FALSE,
    client_name VARCHAR(200),
    compliance_level INT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(250) NOT NULL,
    task_description TEXT,
    assigned_to_user_id INT REFERENCES users(user_id),
    due_date TIMESTAMP,
    completion_percentage INT DEFAULT 0,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_milestone BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    tags VARCHAR(255),
    dependency_task_id INT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    attachment_path TEXT,
    visibility_level VARCHAR(20)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_description VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INT,
    assignment_status VARCHAR(50),
    notes TEXT,
    manager_approval_id INT REFERENCES users(user_id),
    skill_level_required INT,
    assignment_type VARCHAR(50),
    is_remote BOOLEAN DEFAULT FALSE,
    start_time TIMESTAMP,
    end_time TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
INSERT INTO users (username, email, password_hash) VALUES ('admin', 'admin@internal.com', 'dummy_hash_value');
INSERT INTO projects (project_name, status, priority) VALUES ('Alpha Strategy', 'in-progress', 'high');
INSERT INTO project_tasks (task_name, status) VALUES ('Initial Research', 'pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the initial documentation phase.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO users (username, email, password_hash) VALUES ('dev1', 'dev1@internal.com', 'hash2');
INSERT INTO projects (project_name, status, priority) VALUES ('Beta Strategy', 'planning', 'medium');
INSERT INTO project_tasks (task_name, status) VALUES ('Database Schema', 'in-progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Refining schema relations.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 2, 'DBA');
INSERT INTO users (username, email, password_hash) VALUES ('dev2', 'dev2@internal.com', 'hash3');
INSERT INTO projects (project_name, status, priority) VALUES ('Gamma Strategy', 'archived', 'low');
INSERT INTO project_tasks (task_name, status) VALUES ('UX Review', 'completed');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'UX review finished.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 3, 'Designer');
INSERT INTO users (username, email, password_hash) VALUES ('dev3', 'dev3@internal.com', 'hash4');
INSERT INTO projects (project_name, status, priority) VALUES ('Delta Strategy', 'planning', 'high');
INSERT INTO project_tasks (task_name, status) VALUES ('API Gateway', 'pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 4, 'Ready for deployment.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (4, 4, 'Backend Dev');
INSERT INTO users (username, email, password_hash) VALUES ('dev4', 'dev4@internal.com', 'hash5');
INSERT INTO projects (project_name, status, priority) VALUES ('Epsilon Strategy', 'testing', 'high');
INSERT INTO project_tasks (task_name, status) VALUES ('Quality Control', 'in-progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 5, 'Final sanity checks.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (5, 5, 'QA Lead');