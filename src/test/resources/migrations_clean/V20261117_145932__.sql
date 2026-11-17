DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_admin;
DROP USER IF EXISTS bob_dev;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    rank_level INTEGER DEFAULT 1,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(user_id),
    estimated_hours NUMERIC(5, 2)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_admin;
GRANT developer_role TO bob_dev;

GRANT SELECT, INSERT, UPDATE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT ON task_comments TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE users ADD COLUMN security_code VARCHAR(10);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN priority_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE tasks ADD COLUMN version_tag VARCHAR(20);

INSERT INTO users (username, email, department, rank_level) VALUES ('admin_user', 'admin@corp.com', 'IT', 10);
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Alpha', '2023-01-01', 50000.00, 'OPEN');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup DB', 1, 10.5);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial migration completed successfully.');
INSERT INTO project_assignments (project_id, user_id, role_description, assigned_date) VALUES (1, 1, 'Lead', '2023-01-01');

INSERT INTO users (username, email, department, rank_level) VALUES ('dev_user', 'dev@corp.com', 'ENG', 2);
INSERT INTO tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (1, 'Write code', 2, 2, 40.0);
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Working on the backend module.');

UPDATE projects SET status = 'IN_PROGRESS' WHERE project_name = 'Alpha';
UPDATE users SET rank_level = rank_level + 1 WHERE department = 'IT';
UPDATE tasks SET priority = 5 WHERE estimated_hours > 20;

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Follow-up comment on task 1');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 1, 'Manager review for task 2');

-- Maintaining structural integrity
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'PUBLIC';
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE users ADD COLUMN public_profile_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_lead_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN temporary_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);

-- Finalizing setup
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO developer_role;

-- End of migration sequence