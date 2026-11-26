DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    department VARCHAR(50),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    office_location VARCHAR(100),
    preferred_language VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    client_name VARCHAR(200),
    status VARCHAR(50),
    priority_level INT,
    description TEXT,
    created_by_id INT REFERENCES users_app(user_id),
    is_archived BOOLEAN DEFAULT FALSE,
    external_reference_id VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to_id INT REFERENCES users_app(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INT,
    actual_hours INT,
    completion_percentage INT DEFAULT 0,
    task_notes TEXT,
    difficulty_score INT,
    is_blocked BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    performed_by_id INT REFERENCES users_app(user_id),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    log_entry_text TEXT,
    hours_spent INT,
    activity_type VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_app(user_id),
    role_description VARCHAR(100),
    access_level VARCHAR(20),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_app TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON task_logs TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON users_app TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_logs TO data_analyst;

ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN severity_rating INT;

INSERT INTO users_app (username, email, department, job_title) VALUES ('admin_user', 'admin@corp.com', 'IT', 'Admin');
INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Migration', 500000.00, 'In Progress');
INSERT INTO tasks (project_id, task_name, estimated_hours) VALUES (1, 'Database Setup', 40);

INSERT INTO task_logs (log_entry_text, hours_spent, activity_type) VALUES ('Initial schema setup', 8, 'Development');
INSERT INTO task_logs (log_entry_text, hours_spent, activity_type) VALUES ('Security patch applied', 2, 'Maintenance');
INSERT INTO task_logs (log_entry_text, hours_spent, activity_type) VALUES ('Documentation update', 1, 'Admin');

INSERT INTO project_assignments (role_description, access_level) VALUES ('Lead Architect', 'Full');
INSERT INTO project_assignments (role_description, access_level) VALUES ('QA Engineer', 'Read');

UPDATE users_app SET preferred_language = 'EN' WHERE username = 'admin_user';
UPDATE projects SET priority_level = 1 WHERE project_name = 'Cloud Migration';
UPDATE tasks SET completion_percentage = 20 WHERE task_name = 'Database Setup';

ALTER TABLE users_app ALTER COLUMN username TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(250);
ALTER TABLE tasks ALTER COLUMN task_name TYPE VARCHAR(250);

INSERT INTO users_app (username, email) VALUES ('user_one', 'one@test.com'), ('user_two', 'two@test.com'), ('user_three', 'three@test.com'), ('user_four', 'four@test.com'), ('user_five', 'five@test.com');
INSERT INTO projects (project_name) VALUES ('Data Warehouse'), ('Frontend Redesign'), ('Mobile App v2'), ('Security Audit'), ('API Gateway');
INSERT INTO tasks (task_name) VALUES ('Refactor User Auth'), ('Optimize Queries'), ('Create Documentation'), ('Unit Testing'), ('Deployment');
INSERT INTO task_logs (log_entry_text) VALUES ('Daily Standup'), ('Code Review'), ('Pull Request'), ('Merge to Master'), ('Deployment to Dev');

INSERT INTO users_app (username, email) SELECT 'extra_user_' || i, 'extra' || i || '@test.com' FROM generate_series(1, 60) AS i;
INSERT INTO projects (project_name) SELECT 'Legacy Project ' || i FROM generate_series(1, 20) AS i;