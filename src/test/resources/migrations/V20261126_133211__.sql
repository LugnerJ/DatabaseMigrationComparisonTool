DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    tags VARCHAR(100)[]
);

CREATE TABLE project_categories (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    category_name VARCHAR(100)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER
);

CREATE TABLE task_history (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_memberships (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50) DEFAULT 'member'
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('HR', 'HRD');
INSERT INTO departments (name, code) VALUES ('Product', 'PRD');

INSERT INTO users (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob', 'bob@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('dave', 'dave@company.com', 4);
INSERT INTO users (username, email, department_id) VALUES ('eve', 'eve@company.com', 5);

INSERT INTO projects (title, manager_id, budget) VALUES ('Cloud Migration', 1, 50000.00);
INSERT INTO projects (title, manager_id, budget) VALUES ('Campaign Q4', 2, 25000.00);
INSERT INTO projects (title, manager_id, budget) VALUES ('CRM Integration', 3, 75000.00);

INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Refactor Database', 3);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Optimize Queries', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Design Banners', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'API Key Setup', 3);

INSERT INTO project_memberships (project_id, user_id, role) VALUES (1, 1, 'owner');
INSERT INTO project_memberships (project_id, user_id, role) VALUES (1, 5, 'dev');
INSERT INTO project_memberships (project_id, user_id, role) VALUES (2, 2, 'owner');
INSERT INTO project_memberships (project_id, user_id, role) VALUES (3, 3, 'owner');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN status VARCHAR(20) DEFAULT 'open';
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE task_assignments ADD COLUMN note TEXT;

INSERT INTO task_history (task_id, old_value, new_value) VALUES (1, 'Pending', 'In Progress');
INSERT INTO task_history (task_id, old_value, new_value) VALUES (2, 'New', 'Blocked');
INSERT INTO task_history (task_id, old_value, new_value) VALUES (3, 'Open', 'Completed');
INSERT INTO task_history (task_id, old_value, new_value) VALUES (4, 'Open', 'In Progress');

INSERT INTO project_categories (project_id, category_name) VALUES (1, 'Infrastructure');
INSERT INTO project_categories (project_id, category_name) VALUES (2, 'Advertising');
INSERT INTO project_categories (project_id, category_name) VALUES (3, 'Sales Ops');

UPDATE tasks SET status = 'completed' WHERE id = 3;
UPDATE projects SET budget = budget * 1.1 WHERE id = 1;
UPDATE users SET status = 'active' WHERE id > 0;

ALTER TABLE users ALTER COLUMN status SET DEFAULT 'onboarding';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 5;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 10;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE task_history ALTER COLUMN changed_at SET DEFAULT CURRENT_TIMESTAMP;

-- End of migration file --