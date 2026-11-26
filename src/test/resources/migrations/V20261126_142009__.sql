DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS project_lead;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_id INTEGER REFERENCES users(id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(id)
);

CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    log_entry TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    hours_allocated INTEGER
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);

INSERT INTO users (username, email, department_id, role) VALUES ('admin_user', 'admin@corp.com', 1, 'admin');
INSERT INTO users (username, email, department_id, role) VALUES ('dev_user', 'dev@corp.com', 1, 'developer');

INSERT INTO projects (title, lead_id, status) VALUES ('Database Migration', 1, 'active');
INSERT INTO projects (title, lead_id, status) VALUES ('Cloud Deployment', 1, 'active');

INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Schema Creation', 5, 2);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'User Setup', 4, 2);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (2, 'Networking', 3, 2);

INSERT INTO task_logs (task_id, log_entry) VALUES (1, 'Initial migration script prepared');
INSERT INTO task_logs (task_id, log_entry) VALUES (2, 'User credentials generated successfully');

GRANT SELECT, INSERT, UPDATE ON departments TO service_manager;
GRANT SELECT, INSERT, UPDATE ON users TO service_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_manager;
GRANT SELECT, INSERT, UPDATE ON task_logs TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_manager;

GRANT SELECT ON departments TO project_lead;
GRANT SELECT, INSERT ON tasks TO project_lead;
GRANT SELECT, INSERT ON task_logs TO project_lead;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);

INSERT INTO departments (name, budget, contact_email) VALUES ('HR', 100000.00, 'hr@corp.com');
INSERT INTO departments (name, budget, contact_email) VALUES ('Sales', 300000.00, 'sales@corp.com');
INSERT INTO departments (name, budget, contact_email) VALUES ('IT', 750000.00, 'it@corp.com');
INSERT INTO departments (name, budget, contact_email) VALUES ('Finance', 200000.00, 'finance@corp.com');
INSERT INTO departments (name, budget, contact_email) VALUES ('Support', 150000.00, 'support@corp.com');

INSERT INTO users (username, email, department_id, role, office_location) VALUES ('hr_lead', 'hr_lead@corp.com', 3, 'manager', 'Building A');
INSERT INTO users (username, email, department_id, role, office_location) VALUES ('sales_lead', 'sales_lead@corp.com', 4, 'manager', 'Building B');
INSERT INTO users (username, email, department_id, role, office_location) VALUES ('it_lead', 'it_lead@corp.com', 5, 'admin', 'Building C');
INSERT INTO users (username, email, department_id, role, office_location) VALUES ('fin_lead', 'fin_lead@corp.com', 6, 'manager', 'Building D');
INSERT INTO users (username, email, department_id, role, office_location) VALUES ('sup_lead', 'sup_lead@corp.com', 7, 'manager', 'Building E');

INSERT INTO projects (title, lead_id, status, priority_level) VALUES ('Onboarding Portal', 3, 'active', 2);
INSERT INTO projects (title, lead_id, status, priority_level) VALUES ('Sales Dashboard', 4, 'active', 3);
INSERT INTO projects (title, lead_id, status, priority_level) VALUES ('System Audit', 5, 'pending', 5);
INSERT INTO projects (title, lead_id, status, priority_level) VALUES ('Budget Review', 6, 'active', 4);
INSERT INTO projects (title, lead_id, status, priority_level) VALUES ('Support Ticket System', 7, 'active', 2);

INSERT INTO tasks (project_id, title, priority, assigned_to, deadline) VALUES (3, 'Design UI', 2, 3, '2024-12-01 09:00:00');
INSERT INTO tasks (project_id, title, priority, assigned_to, deadline) VALUES (4, 'Integrate API', 3, 4, '2024-12-05 17:00:00');
INSERT INTO tasks (project_id, title, priority, assigned_to, deadline) VALUES (5, 'Log extraction', 5, 5, '2024-12-10 12:00:00');
INSERT INTO tasks (project_id, title, priority, assigned_to, deadline) VALUES (6, 'Expense report', 4, 6, '2024-12-15 10:00:00');
INSERT INTO tasks (project_id, title, priority, assigned_to, deadline) VALUES (7, 'Bug fix', 1, 7, '2024-12-20 08:00:00');

INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (3, 3, 40);
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (4, 4, 80);
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (5, 5, 20);
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (6, 6, 60);
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (7, 7, 30);

INSERT INTO task_logs (task_id, log_entry) VALUES (3, 'UI prototype started');
INSERT INTO task_logs (task_id, log_entry) VALUES (4, 'API integration documentation reviewed');
INSERT INTO task_logs (task_id, log_entry) VALUES (5, 'Audit parameters defined');
INSERT INTO task_logs (task_id, log_entry) VALUES (6, 'Initial data export completed');
INSERT INTO task_logs (task_id, log_entry) VALUES (7, 'Priority bug identified');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'completed' WHERE id = 1;
UPDATE tasks SET priority = 10 WHERE id = 1;
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_lead;
REVOKE INSERT ON ALL TABLES IN SCHEMA public FROM project_lead;
GRANT INSERT ON tasks TO project_lead;
GRANT INSERT ON task_logs TO project_lead;
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN status TYPE VARCHAR(50);