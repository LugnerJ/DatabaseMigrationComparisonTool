DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INT DEFAULT 1,
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    task_name VARCHAR(255),
    details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    severity_rank INT
);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN version INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_weight INT DEFAULT 0;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO users (username, email, bio, department) VALUES ('admin_user', 'admin@corp.com', 'System Administrator', 'IT');
INSERT INTO users (username, email, bio, department) VALUES ('dev_user', 'dev@corp.com', 'Lead Developer', 'Engineering');

INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Alpha Project', 'Core infrastructure upgrade', 50000.00, 'active');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Beta Project', 'Research and Development', 25000.00, 'planning');

INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Setup Database', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Configure Server', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (2, 2, 'Initial Research', 40);

UPDATE users SET account_balance = 1000.00 WHERE username = 'admin_user';
UPDATE projects SET status = 'completed' WHERE title = 'Alpha Project' AND version = 1;

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Architect');

ALTER TABLE project_tasks RENAME TO tasks;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_username VARCHAR(255)
);

INSERT INTO audit_log (table_name, action_type, actor_username) VALUES ('projects', 'CREATE', 'admin_user');
INSERT INTO audit_log (table_name, action_type, actor_username) VALUES ('tasks', 'UPDATE', 'dev_user');

ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE tasks SET priority_weight = 10 WHERE estimated_hours > 20;

CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255),
    company VARCHAR(255)
);

ALTER TABLE client_contacts ADD COLUMN notes TEXT;
ALTER TABLE client_contacts ADD COLUMN rating INT DEFAULT 5;

INSERT INTO client_contacts (name, email, company) VALUES ('John Doe', 'john@example.com', 'Tech Corp');
INSERT INTO client_contacts (name, email, company) VALUES ('Jane Smith', 'jane@example.com', 'Design Studio');

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;

DELETE FROM audit_log WHERE log_timestamp < '2023-01-01';

UPDATE tasks SET is_completed = TRUE WHERE task_name = 'Setup Database';

ALTER TABLE users ADD COLUMN access_level INT DEFAULT 1;

COMMIT;