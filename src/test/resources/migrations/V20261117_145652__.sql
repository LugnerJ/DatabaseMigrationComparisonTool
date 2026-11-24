DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL UNIQUE,
    head_id INTEGER
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    lead_id INTEGER REFERENCES users(id),
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role TEXT NOT NULL,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO project_viewer;
GRANT SELECT ON users TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_members TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Product', 'PRD');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');

INSERT INTO users (username, full_name, email, department_id) VALUES ('alice_dev', 'Alice Dev', 'alice@company.com', 1);
INSERT INTO users (username, full_name, email, department_id) VALUES ('bob_mgr', 'Bob Manager', 'bob@company.com', 2);

INSERT INTO projects (name, description, budget, lead_id) VALUES ('Alpha', 'Core infrastructure migration', 50000.00, 2);
INSERT INTO projects (name, description, budget, lead_id) VALUES ('Beta', 'Customer portal revamp', 75000.00, 2);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 1, 'Lead Developer');

INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Setup CI/CD', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Refactor DB', 2, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (2, 'Login UI', 1, 1);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);

INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO users (username, full_name, email, department_id) VALUES ('charlie_sales', 'Charlie Sales', 'charlie@company.com', 4);
INSERT INTO projects (name, description, budget) VALUES ('Gamma', 'Q4 Strategy', 20000.00);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Lead generation', 3);

UPDATE projects SET status = 'active' WHERE id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 1;

ALTER TABLE project_tasks RENAME TO tasks;
ALTER TABLE project_members RENAME TO memberships;

INSERT INTO users (username, full_name, email) VALUES ('temp_user', 'Temp User', 'temp@company.com');
UPDATE users SET is_active = FALSE WHERE username = 'temp_user';

INSERT INTO departments (name, code) VALUES ('HR', 'HRD');
INSERT INTO users (username, full_name, email, department_id) VALUES ('diana_hr', 'Diana HR', 'diana@company.com', 5);
INSERT INTO projects (name, description) VALUES ('Delta', 'Culture initiative');
INSERT INTO memberships (project_id, user_id, role) VALUES (1, 2, 'Admin');

UPDATE tasks SET priority = 5 WHERE project_id = 1;
UPDATE projects SET budget = budget + 1000.00 WHERE id = 1;
UPDATE departments SET budget_allocation = 100000.00 WHERE code = 'ENG';

INSERT INTO users (username, full_name, email) VALUES ('admin_a', 'Admin Alpha', 'admin_a@corp.com');
INSERT INTO users (username, full_name, email) VALUES ('admin_b', 'Admin Beta', 'admin_b@corp.com');
INSERT INTO users (username, full_name, email) VALUES ('admin_c', 'Admin Gamma', 'admin_c@corp.com');

UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE id = 2;
UPDATE tasks SET due_date = CURRENT_DATE + INTERVAL '7 days' WHERE project_id = 2;

COMMIT;