DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00,
    login_count INTEGER DEFAULT 0
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    address VARCHAR(500),
    phone_number VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget DECIMAL(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    owner_id INTEGER REFERENCES users(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(20),
    performed_by VARCHAR(255),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_profiles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO app_user;
GRANT SELECT, INSERT ON TABLE task_comments TO app_user;
GRANT SELECT ON TABLE users TO app_user;

INSERT INTO users (username, email, account_balance) VALUES ('admin_root', 'root@system.local', 999999.99);
INSERT INTO users (username, email, account_balance) VALUES ('john_doe', 'john@example.com', 150.50);
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'System', 'Administrator', 'Primary system account');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (2, 'John', 'Doe', 'Senior Developer at Large');

INSERT INTO projects (name, description, budget, priority, owner_id) VALUES ('Migration Alpha', 'Database architecture overhaul', 50000.00, 5, 1);
INSERT INTO project_tasks (project_id, title, status, estimated_hours, deadline) VALUES (1, 'Setup Schema', 'completed', 10, CURRENT_TIMESTAMP + INTERVAL '2 days');
INSERT INTO project_tasks (project_id, title, status, estimated_hours, deadline) VALUES (1, 'Migrate Data', 'in-progress', 40, CURRENT_TIMESTAMP + INTERVAL '5 days');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Initial schema design looks solid.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Proceeding with bulk insert scripts.');

INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Lead Architect');

INSERT INTO audit_logs (table_name, operation, performed_by, details) VALUES ('users', 'INSERT', 'admin_root', 'Created initial user john_doe');
INSERT INTO audit_logs (table_name, operation, performed_by, details) VALUES ('projects', 'INSERT', 'admin_root', 'Initialized project Migration Alpha');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN internal_id UUID DEFAULT gen_random_uuid();
ALTER TABLE audit_logs ADD COLUMN severity INTEGER DEFAULT 1;

INSERT INTO users (username, email, account_balance) VALUES ('jane_smith', 'jane@example.com', 200.00);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Jane', 'Smith');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 3, 'QA Engineer');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Added new test cases.');

UPDATE projects SET budget = 55000.00 WHERE id = 1;
UPDATE project_tasks SET status = 'completed' WHERE id = 1;

INSERT INTO audit_logs (table_name, operation, performed_by, details) VALUES ('users', 'INSERT', 'admin_root', 'Created user jane_smith');
INSERT INTO audit_logs (table_name, operation, performed_by, details) VALUES ('projects', 'UPDATE', 'admin_root', 'Updated budget for Migration Alpha');

SELECT id, username, email FROM users WHERE is_active = TRUE;
SELECT p.name, t.title, t.status FROM projects p JOIN project_tasks t ON p.id = t.project_id;
SELECT u.username, a.role FROM users u JOIN project_assignments a ON u.id = a.user_id;
SELECT * FROM audit_logs ORDER BY timestamp DESC LIMIT 10;