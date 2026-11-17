DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'employee',
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);

INSERT INTO users (username, email, department_id, role) VALUES ('alice_eng', 'alice@company.com', 1, 'lead');
INSERT INTO users (username, email, department_id, role) VALUES ('bob_mkt', 'bob@company.com', 2, 'manager');

INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Alpha', 'Legacy Upgrade', '2023-01-01', 1);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Beta', 'Market Expansion', '2023-02-01', 2);

INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Refactor DB', 3, 'in_progress');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Optimize Queries', 2, 'pending');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (2, 'Campaign Setup', 1, 'pending');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 8;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);

CREATE INDEX idx_users_department ON users(department_id);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_status ON project_tasks(status);

COMMENT ON TABLE users IS 'Table storing corporate user information';
COMMENT ON COLUMN users.username IS 'Unique identifier for login';
COMMENT ON TABLE projects IS 'Active company projects';

INSERT INTO users (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('dave', 'dave@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('eve', 'eve@company.com', 2);

INSERT INTO project_members (project_id, user_id) VALUES (1, 1);
INSERT INTO project_members (project_id, user_id) VALUES (1, 3);
INSERT INTO project_members (project_id, user_id) VALUES (2, 2);
INSERT INTO project_members (project_id, user_id) VALUES (2, 5);

UPDATE users SET role = 'admin' WHERE username = 'alice_eng';
UPDATE project_tasks SET status = 'completed' WHERE task_name = 'Refactor DB';
UPDATE departments SET budget = budget + 50000 WHERE name = 'Engineering';

DELETE FROM project_tasks WHERE status = 'pending' AND priority = 1;

VACUUM ANALYZE users;
VACUUM ANALYZE projects;

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;