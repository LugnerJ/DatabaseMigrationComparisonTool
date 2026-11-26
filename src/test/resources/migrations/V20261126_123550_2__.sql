DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    full_name VARCHAR(200),
    bio TEXT,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    created_by INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON users_profiles TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO users_profiles (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO users_profiles (username, email, full_name) VALUES ('dev_one', 'dev1@corp.com', 'Developer One');
INSERT INTO projects (project_name, start_date, budget, created_by) VALUES ('Database Migration', '2023-01-01', 50000.00, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, status) VALUES (1, 'Design Schema', 2, 'In Progress');

CREATE INDEX idx_project_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_projects_name ON projects(project_name);
CREATE INDEX idx_users_email ON users_profiles(email);
CREATE INDEX idx_project_members_user ON project_members(user_id);
CREATE INDEX idx_project_tasks_status ON project_tasks(status);

ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER DEFAULT 1;

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Initial Analysis', 5, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Security Review', 3, 15);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Backup Strategy', 4, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Documentation', 2, 8);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Testing Phase', 5, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Final Integration', 5, 50);

INSERT INTO project_members (project_id, user_id, role, is_lead) VALUES (1, 1, 'Manager', TRUE);
INSERT INTO project_members (project_id, user_id, role, is_lead) VALUES (1, 2, 'Developer', FALSE);

UPDATE projects SET status = 'active' WHERE project_name = 'Database Migration';
UPDATE users_profiles SET preferences_data = 'dark_mode' WHERE username = 'admin_user';

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) SELECT 1, 'Auto-generated Task ' || i, (i % 5) + 1, (i * 2) FROM generate_series(1, 10) AS i;

COMMIT;