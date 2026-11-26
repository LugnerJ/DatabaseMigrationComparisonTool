DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_role VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    description TEXT
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 300000.00);

INSERT INTO users (username, email, department_id, role) VALUES ('alice_dev', 'alice@company.com', 1, 'Manager');
INSERT INTO users (username, email, department_id, role) VALUES ('bob_mark', 'bob@company.com', 2, 'Lead');
INSERT INTO users (username, email, department_id, role) VALUES ('charlie_ops', 'charlie@company.com', 3, 'Analyst');

INSERT INTO projects (name, manager_id, start_date, end_date, budget_allocated, status, priority) 
VALUES ('Cloud Migration', 1, '2024-01-01', '2024-12-31', 100000.00, 'Active', 1);

INSERT INTO projects (name, manager_id, start_date, end_date, budget_allocated, status, priority) 
VALUES ('Market Expansion', 2, '2024-02-01', '2024-06-30', 50000.00, 'Planning', 2);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score, description) 
VALUES (1, 'Setup VPC', 1, '2024-02-01 09:00:00', 5, 'Configure network architecture');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score, description) 
VALUES (1, 'Database Migration', 1, '2024-03-01 09:00:00', 8, 'Perform schema extraction and load');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score, description) 
VALUES (2, 'Campaign Strategy', 2, '2024-03-15 17:00:00', 3, 'Outline social media presence');

ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

UPDATE projects SET last_updated = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE projects SET last_updated = CURRENT_TIMESTAMP WHERE id = 2;
UPDATE users SET is_verified = TRUE WHERE id = 1;
UPDATE project_tasks SET priority_level = 1 WHERE id = 1;
UPDATE project_tasks SET priority_level = 2 WHERE id = 2;
UPDATE departments SET contact_email = 'eng@company.com' WHERE name = 'Engineering';
UPDATE departments SET contact_email = 'mark@company.com' WHERE name = 'Marketing';
UPDATE departments SET contact_email = 'ops@company.com' WHERE name = 'Operations';

INSERT INTO project_members (project_id, user_id, assigned_role, hours_allocated) VALUES (1, 1, 'Lead', 40);
INSERT INTO project_members (project_id, user_id, assigned_role, hours_allocated) VALUES (1, 3, 'Analyst', 20);
INSERT INTO project_members (project_id, user_id, assigned_role, hours_allocated) VALUES (2, 2, 'Manager', 40);

CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_users_dept ON users(department_id);
CREATE INDEX idx_projects_manager ON projects(manager_id);

INSERT INTO users (username, email, department_id, role) VALUES ('guest_user', 'guest@company.com', 1, 'Viewer');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score, description, priority_level) 
VALUES (2, 'Data Cleaning', 3, '2024-04-01 12:00:00', 4, 'Standardize CSV data formats', 3);

ALTER TABLE projects ADD COLUMN region VARCHAR(50);
UPDATE projects SET region = 'US-EAST' WHERE id = 1;
UPDATE projects SET region = 'EU-WEST' WHERE id = 2;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score, description, priority_level) 
VALUES (1, 'Load Testing', 1, '2024-05-01 10:00:00', 9, 'Simulate high volume user traffic', 1);

INSERT INTO projects (name, manager_id, start_date, end_date, budget_allocated, status, priority, region) 
VALUES ('Research Lab', 3, '2024-06-01', '2025-06-01', 200000.00, 'Initiated', 3, 'US-WEST');

ALTER TABLE departments ADD COLUMN location_code VARCHAR(10);
UPDATE departments SET location_code = 'NYC' WHERE name = 'Engineering';
UPDATE departments SET location_code = 'LDN' WHERE name = 'Marketing';
UPDATE departments SET location_code = 'TOK' WHERE name = 'Operations';

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;

UPDATE project_tasks SET tags = 'infrastructure' WHERE id = 1;
UPDATE project_tasks SET tags = 'db' WHERE id = 2;
UPDATE project_tasks SET tags = 'marketing' WHERE id = 3;

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score, description, priority_level, tags) 
VALUES (3, 'Equipment Purchase', 3, '2024-07-01 09:00:00', 2, 'Purchase lab servers', 2, 'hardware');