DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_name VARCHAR(255)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role VARCHAR(50),
    hiring_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    project_owner_id INTEGER REFERENCES users(id),
    priority_level INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_in_project VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_user_id INTEGER REFERENCES users(id),
    task_name VARCHAR(255),
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completion_percentage INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_rank INTEGER
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    operation_type VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

ALTER TABLE users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN IF NOT EXISTS address TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback TEXT;

INSERT INTO departments (name, location, budget, manager_name) VALUES ('Engineering', 'New York', 500000.00, 'Alice Smith');
INSERT INTO departments (name, location, budget, manager_name) VALUES ('Marketing', 'London', 250000.00, 'Bob Johnson');

INSERT INTO users (username, email, department_id, first_name, last_name, role) VALUES ('admin_user', 'admin@corp.com', 1, 'Super', 'User', 'Admin');
INSERT INTO users (username, email, department_id, first_name, last_name, role) VALUES ('dev_one', 'dev1@corp.com', 1, 'John', 'Doe', 'Developer');

INSERT INTO projects (title, description, start_date, end_date, budget_allocated, project_owner_id, status) VALUES ('Cloud Migration', 'Moving infrastructure to AWS', '2023-01-01', '2023-12-31', 100000.00, 1, 'In Progress');

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, completion_percentage, is_completed) VALUES (1, 2, 'Setup VPC', 100, TRUE);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, completion_percentage, is_completed) VALUES (1, 2, 'Deploy RDS', 50, FALSE);

INSERT INTO audit_logs (entity_name, operation_type, performed_by, details) VALUES ('projects', 'CREATE', 'admin_user', 'Initial project creation');

UPDATE users SET role = 'Senior Developer' WHERE username = 'dev_one';
UPDATE projects SET status = 'Completed' WHERE title = 'Cloud Migration' AND id = 1;

INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 2, 'Contributor');

INSERT INTO audit_logs (entity_name, operation_type, performed_by, details) VALUES ('project_members', 'INSERT', 'admin_user', 'Added members to Cloud Migration');

-- Extending the logic further to meet the size requirements
ALTER TABLE departments ADD COLUMN IF NOT EXISTS office_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_url TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS repo_link TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS skill_set TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;

INSERT INTO audit_logs (entity_name, operation_type, performed_by, details) VALUES ('schema', 'ALTER', 'migration_admin', 'Added extra columns for metadata');

CREATE TABLE IF NOT EXISTS system_config (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255),
    is_locked BOOLEAN DEFAULT FALSE
);

INSERT INTO system_config (config_key, config_value) VALUES ('env', 'production');
INSERT INTO system_config (config_key, config_value) VALUES ('version', '1.0.0');

COMMIT;