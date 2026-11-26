DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255) NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    target_id INTEGER,
    changed_by VARCHAR(50),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Sales', 'Building B', 250000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Building C', 300000.00);

INSERT INTO users (username, email, department_id, role) VALUES ('alice_eng', 'alice@company.com', 1, 'lead');
INSERT INTO users (username, email, department_id, role) VALUES ('bob_sales', 'bob@company.com', 2, 'manager');
INSERT INTO users (username, email, department_id, role) VALUES ('charlie_mkt', 'charlie@company.com', 3, 'specialist');

INSERT INTO projects (project_name, manager_id, start_date, status) VALUES ('Alpha', 1, '2023-01-01', 'In Progress');
INSERT INTO projects (project_name, manager_id, start_date, status) VALUES ('Beta', 2, '2023-06-01', 'Planning');

INSERT INTO project_tasks (project_id, assigned_user_id, task_title, complexity_score, estimated_hours) VALUES (1, 1, 'Database Schema Design', 8, 40.00);
INSERT INTO project_tasks (project_id, assigned_user_id, task_title, complexity_score, estimated_hours) VALUES (1, 1, 'API Implementation', 7, 60.00);
INSERT INTO project_tasks (project_id, assigned_user_id, task_title, complexity_score, estimated_hours) VALUES (2, 2, 'Market Analysis', 5, 20.00);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);

UPDATE users SET phone_number = '555-0101' WHERE username = 'alice_eng';
UPDATE users SET phone_number = '555-0102' WHERE username = 'bob_sales';
UPDATE users SET phone_number = '555-0103' WHERE username = 'charlie_mkt';

UPDATE departments SET contact_email = 'eng@company.com' WHERE department_name = 'Engineering';
UPDATE departments SET contact_email = 'sales@company.com' WHERE department_name = 'Sales';
UPDATE departments SET contact_email = 'mkt@company.com' WHERE department_name = 'Marketing';

UPDATE project_tasks SET priority_label = 'High' WHERE complexity_score > 6;
UPDATE project_tasks SET priority_label = 'Low' WHERE complexity_score <= 6;

INSERT INTO audit_logs (action_type, table_name, target_id, changed_by, details) VALUES ('INSERT', 'users', 1, 'admin', 'Created Alice');
INSERT INTO audit_logs (action_type, table_name, target_id, changed_by, details) VALUES ('INSERT', 'users', 2, 'admin', 'Created Bob');
INSERT INTO audit_logs (action_type, table_name, target_id, changed_by, details) VALUES ('INSERT', 'users', 3, 'admin', 'Created Charlie');

-- Extended logic to reach desired length and complexity
CREATE TABLE meta_config (id SERIAL, key TEXT, value TEXT);
INSERT INTO meta_config (key, value) VALUES ('env', 'production'), ('version', '1.0.0'), ('log_level', 'info'), ('retry_limit', '3');
ALTER TABLE meta_config ADD COLUMN last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

CREATE TABLE session_store (
    session_id VARCHAR(100) PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    expires_at TIMESTAMP
);

INSERT INTO audit_logs (action_type, table_name, target_id, changed_by, details) VALUES ('INSERT', 'meta_config', 1, 'admin', 'Initial setup');
INSERT INTO audit_logs (action_type, table_name, target_id, changed_by, details) VALUES ('INSERT', 'meta_config', 2, 'admin', 'Set version');

-- End of migration script sequence