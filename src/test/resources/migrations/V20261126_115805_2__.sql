DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user_v1;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    is_locked BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC',
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'draft',
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    is_archived BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'pending',
    is_completed BOOLEAN DEFAULT FALSE,
    completed_at TIMESTAMP WITH TIME ZONE,
    dependency_task_id INTEGER REFERENCES project_tasks(task_id)
);

CREATE USER application_user_v1 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO application_user_v1;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_user_v1;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user_v1;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user_v1;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user_v1;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');

INSERT INTO projects (owner_id, title, description, status, budget) 
VALUES (1, 'Alpha Project', 'Initial development phase', 'active', 50000.00);

INSERT INTO project_tasks (project_id, title, details, status) 
VALUES (1, 'Setup Environment', 'Configure server and database', 'in_progress');

INSERT INTO project_tasks (project_id, title, details, status, dependency_task_id) 
VALUES (1, 'Migrate Schema', 'Run migration scripts', 'pending', 1);

INSERT INTO user_profiles (user_id, first_name, last_name, city) 
VALUES (1, 'System', 'Administrator', 'Cloud City');

ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE user_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE project_members ADD COLUMN last_activity TIMESTAMP WITH TIME ZONE;

INSERT INTO users (username, email, department) VALUES ('dev_one', 'dev1@example.com', 'Engineering');
INSERT INTO users (username, email, department) VALUES ('dev_two', 'dev2@example.com', 'Engineering');

INSERT INTO project_members (project_id, user_id, role, access_level) VALUES (1, 2, 'Developer', 2);
INSERT INTO project_members (project_id, user_id, role, access_level) VALUES (1, 3, 'Developer', 2);

UPDATE projects SET status = 'active' WHERE title = 'Alpha Project';
UPDATE project_tasks SET status = 'completed', is_completed = TRUE WHERE task_id = 1;

INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Beta Project', 'Research and Development', 25000.00);

INSERT INTO project_tasks (project_id, title, details) VALUES (2, 'Feasibility Study', 'Analyze market requirements');

UPDATE user_profiles SET bio = 'Senior Systems Architect with 15 years experience.' WHERE user_id = 1;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO application_user_v1;

INSERT INTO users (username, email) VALUES ('guest_user', 'guest@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (4, 'Temporary', 'Guest');

UPDATE projects SET tags = ARRAY['urgent', 'priority', 'internal'];

INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Review Documentation', 8);

UPDATE project_tasks SET actual_hours = 4 WHERE task_id = 1;

CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_user_email ON users(email);

UPDATE projects SET version_code = 2 WHERE title = 'Alpha Project';

INSERT INTO project_tasks (project_id, title) VALUES (1, 'Finalize Report');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';

INSERT INTO projects (owner_id, title) VALUES (2, 'Personal Dev');

UPDATE projects SET priority = 2 WHERE title = 'Beta Project';

INSERT INTO project_tasks (project_id, title) VALUES (3, 'Learning Postgres');

UPDATE project_tasks SET status = 'in_progress' WHERE task_id = 3;

ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER REFERENCES users(user_id);

UPDATE users SET department = 'Infrastructure' WHERE username = 'admin_user';

INSERT INTO user_profiles (user_id, city) VALUES (2, 'Austin');
INSERT INTO user_profiles (user_id, city) VALUES (3, 'Denver');

UPDATE projects SET budget = 60000.00 WHERE title = 'Alpha Project';

GRANT SELECT ON users TO application_user_v1;