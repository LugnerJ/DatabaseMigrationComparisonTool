DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    profile_info TEXT,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(id),
    title TEXT NOT NULL,
    deadline TIMESTAMP,
    priority INTEGER DEFAULT 0,
    status TEXT DEFAULT 'pending',
    budget_allocated NUMERIC(15, 2),
    description TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    task_name TEXT NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT ON departments TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON users TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user_alpha;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_user_beta;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);

INSERT INTO users (username, email, department_id, bio) VALUES ('alice_dev', 'alice@company.com', 1, 'Senior Backend Engineer');
INSERT INTO users (username, email, department_id, bio) VALUES ('bob_mkt', 'bob@company.com', 2, 'Marketing Specialist');
INSERT INTO users (username, email, department_id, bio) VALUES ('charlie_hr', 'charlie@company.com', 3, 'HR Manager');

INSERT INTO projects (owner_id, title, deadline, status, budget_allocated) VALUES (1, 'System Migration', '2025-12-31 23:59:59', 'active', 50000.00);
INSERT INTO projects (owner_id, title, deadline, status, budget_allocated) VALUES (2, 'Campaign 2024', '2024-06-30 23:59:59', 'pending', 20000.00);

INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 1, 'Database Schema Design', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 1, 'Migration Scripting', 80);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (2, 2, 'Ad Copy Creation', 20);

ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN slack_handle TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 5;
ALTER TABLE departments ADD COLUMN location TEXT;

INSERT INTO departments (name, code, budget, location) VALUES ('Operations', 'OPS', 300000.00, 'New York');
INSERT INTO users (username, email, department_id, bio, phone_number) VALUES ('dave_ops', 'dave@company.com', 4, 'Ops Lead', '555-0101');
INSERT INTO projects (owner_id, title, deadline, status, budget_allocated, progress_percentage) VALUES (3, 'Logistics Update', '2025-01-01 00:00:00', 'active', 75000.00, 15);

UPDATE users SET is_active = TRUE WHERE username = 'alice_dev';
UPDATE projects SET status = 'completed' WHERE title = 'Campaign 2024';
UPDATE departments SET budget = budget * 1.1 WHERE code = 'ENG';

INSERT INTO project_members (project_id, user_id) VALUES (1, 1);
INSERT INTO project_members (project_id, user_id) VALUES (2, 2);
INSERT INTO project_members (project_id, user_id) VALUES (3, 3);

ALTER TABLE project_tasks ADD COLUMN priority_level TEXT DEFAULT 'medium';
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE users ADD COLUMN office_building_number INTEGER;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;

INSERT INTO users (username, email, department_id, bio, hire_date) VALUES ('eve_manager', 'eve@company.com', 1, 'Department Manager', '2020-01-01');
UPDATE projects SET manager_id = 4 WHERE title = 'System Migration';

INSERT INTO projects (owner_id, title, status, budget_allocated) VALUES (4, 'Internal Audit', 'pending', 0.00);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, priority_level) VALUES (3, 4, 'Initial Review', 10, 'high');

UPDATE projects SET progress_percentage = 100 WHERE status = 'completed';
UPDATE users SET office_building_number = 5 WHERE username = 'alice_dev';
UPDATE users SET office_building_number = 2 WHERE username = 'bob_mkt';
UPDATE users SET office_building_number = 3 WHERE username = 'charlie_hr';

ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN risk_factor INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN emergency_contact_name TEXT;

INSERT INTO users (username, email, department_id, bio) VALUES ('frank_support', 'frank@company.com', 4, 'Support Lead');
UPDATE departments SET head_of_department_id = 4 WHERE code = 'ENG';
UPDATE departments SET head_of_department_id = 2 WHERE code = 'MKT';

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (3, 'Compliance Check', 5);
UPDATE project_tasks SET sub_task_count = 2 WHERE task_name = 'Database Schema Design';
UPDATE users SET emergency_contact_name = 'Jane Doe' WHERE username = 'alice_dev';

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

INSERT INTO projects (owner_id, title, status) VALUES (1, 'Archive Project', 'archived');
UPDATE users SET is_active = FALSE WHERE username = 'frank_support';

COMMIT;