DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_type VARCHAR(20) DEFAULT 'standard'
);

CREATE TABLE user_profiles (
    user_id INT PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20),
    address VARCHAR(255)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INT REFERENCES users(id),
    status VARCHAR(20) DEFAULT 'planning'
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INT DEFAULT 1,
    assigned_to INT REFERENCES users(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    created_by INT REFERENCES users(id)
);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

INSERT INTO users (username, email, account_type) VALUES ('admin', 'admin@sys.local', 'admin');
INSERT INTO users (username, email, account_type) VALUES ('worker_01', 'w1@sys.local', 'standard');
INSERT INTO users (username, email, account_type) VALUES ('worker_02', 'w2@sys.local', 'standard');

INSERT INTO projects (project_name, description, budget, owner_id) VALUES ('Alpha Phase', 'Core architecture', 50000.00, 1);
INSERT INTO projects (project_name, description, budget, owner_id) VALUES ('Beta Phase', 'User feedback loop', 25000.00, 1);

INSERT INTO project_tasks (project_id, title, priority, assigned_to, created_by) VALUES (1, 'Setup Database', 1, 2, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, created_by) VALUES (1, 'API Design', 2, 3, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, created_by) VALUES (2, 'UI Prototyping', 1, 2, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, created_by) VALUES (2, 'Auth Integration', 3, 3, 1);

INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'System', 'Admin', 'Root user');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (2, 'Jane', 'Doe', 'DevOps engineer');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (3, 'John', 'Smith', 'Frontend developer');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Backend Engineer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Project Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'UI Designer');

UPDATE project_tasks SET estimated_hours = 40, updated_at = CURRENT_TIMESTAMP WHERE priority = 1;
UPDATE project_tasks SET estimated_hours = 20, updated_at = CURRENT_TIMESTAMP WHERE priority = 2;
UPDATE project_tasks SET estimated_hours = 15, updated_at = CURRENT_TIMESTAMP WHERE priority = 3;

ALTER TABLE projects ADD COLUMN priority_score INT DEFAULT 0;
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'open';

UPDATE users SET department = 'IT' WHERE username = 'admin';
UPDATE users SET department = 'Engineering' WHERE username LIKE 'worker%';

UPDATE projects SET priority_score = 10 WHERE budget > 40000;
UPDATE projects SET priority_score = 5 WHERE budget <= 40000;

UPDATE project_tasks SET status = 'in-progress' WHERE title = 'Setup Database';
UPDATE project_tasks SET status = 'completed' WHERE title = 'UI Prototyping';

-- End of migration script structure --