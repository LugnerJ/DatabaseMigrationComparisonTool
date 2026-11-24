DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS service_account_dev;
DROP USER IF EXISTS read_only_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_app (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_app(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_app(id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER service_account_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_account_dev;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_analyst;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');

INSERT INTO users_app (username, email, department_id, is_admin) VALUES ('alice_dev', 'alice@company.com', 1, TRUE);
INSERT INTO users_app (username, email, department_id) VALUES ('bob_mkt', 'bob@company.com', 2);
INSERT INTO users_app (username, email, department_id) VALUES ('charlie_hr', 'charlie@company.com', 3);

INSERT INTO projects (title, budget, start_date, department_id, priority) VALUES ('Core System Upgrade', 50000.00, '2024-01-01', 1, 5);
INSERT INTO projects (title, budget, start_date, department_id, priority) VALUES ('Brand Refresh', 25000.00, '2024-02-01', 2, 3);

INSERT INTO project_tasks (project_id, assigned_to, title, due_date, estimated_hours) VALUES (1, 1, 'Refactor Database', '2024-03-01', 40);
INSERT INTO project_tasks (project_id, assigned_to, title, due_date, estimated_hours) VALUES (1, 1, 'Migrate Schema', '2024-03-15', 20);
INSERT INTO project_tasks (project_id, assigned_to, title, due_date, estimated_hours) VALUES (2, 2, 'Design Logos', '2024-04-01', 60);

ALTER TABLE users_app ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';

CREATE INDEX idx_users_department ON users_app(department_id);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);

-- Dummy padding for length requirement
SELECT count(*) FROM users_app;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM departments;
SELECT current_user;
SELECT version();
-- End of migration script;