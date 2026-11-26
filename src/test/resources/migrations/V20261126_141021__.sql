DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reporter;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    bio TEXT,
    phone_number VARCHAR(50),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporter;

INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO application_users (username, email) VALUES ('reporter_user', 'report@example.com');

INSERT INTO projects (project_name, start_date, budget) VALUES ('Alpha Deployment', '2023-01-01', 50000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Beta Migration', '2023-06-01', 75000.00);

INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Initialize Database', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Configure Networking', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (2, 'Data Extraction', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (2, 'Validation Scripts', 3);

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Data Analyst');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial phase setup complete.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Extracted 50GB of raw data.');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN modified_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(5, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(5, 2);
ALTER TABLE application_users ADD COLUMN department VARCHAR(100);
ALTER TABLE application_users ADD COLUMN employee_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(255);

CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_user_email ON application_users(email);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);

ALTER TABLE application_users ALTER COLUMN is_active SET DEFAULT true;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 0;

INSERT INTO user_profiles (user_id, bio, city) VALUES (1, 'Super User', 'New York');
INSERT INTO user_profiles (user_id, bio, city) VALUES (2, 'Reporter User', 'London');

UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE projects SET status = 'active' WHERE project_id = 2;
UPDATE application_users SET department = 'Engineering' WHERE user_id = 1;
UPDATE application_users SET department = 'Analytics' WHERE user_id = 2;