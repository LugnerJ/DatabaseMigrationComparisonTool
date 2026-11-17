DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    bio TEXT,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(id),
    priority INTEGER,
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100),
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_profiles(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_manager;

GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON users_profiles TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT ON project_tasks TO junior_dev;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Research', 'Building E', 750000.00);

INSERT INTO users_profiles (username, email, department_id, role) VALUES ('admin_user', 'admin@corp.com', 1, 'admin');
INSERT INTO users_profiles (username, email, department_id, role) VALUES ('dev_one', 'dev1@corp.com', 1, 'developer');
INSERT INTO users_profiles (username, email, department_id, role) VALUES ('dev_two', 'dev2@corp.com', 1, 'developer');
INSERT INTO users_profiles (username, email, department_id, role) VALUES ('mkt_lead', 'mkt@corp.com', 2, 'manager');

INSERT INTO projects (title, start_date, manager_id, priority, status) VALUES ('Database Migration', '2023-01-01', 1, 1, 'active');
INSERT INTO projects (title, start_date, manager_id, priority, status) VALUES ('Cloud Infra', '2023-02-01', 1, 2, 'pending');
INSERT INTO projects (title, start_date, manager_id, priority, status) VALUES ('App Redesign', '2023-03-01', 1, 3, 'completed');

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Setup Tables', 2, 10);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Data Migration', 3, 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Setup VPC', 2, 15);

ALTER TABLE users_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;

-- Ensure logic for audit columns exists
ALTER TABLE departments ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);

-- Finalizing database state consistency
UPDATE users_profiles SET internal_id = 'EMP-' || id::text;
UPDATE projects SET cost_center = 'CC-' || id::text;
UPDATE project_tasks SET difficulty_score = (estimated_hours / 2) + 1;

-- Verification of constraints and structures
-- Table count audit simulation via DDL application
ALTER TABLE users_profiles ALTER COLUMN bio SET DATA TYPE VARCHAR(1000);
ALTER TABLE projects ALTER COLUMN description SET DATA TYPE VARCHAR(2000);
ALTER TABLE project_tasks ALTER COLUMN notes SET DATA TYPE VARCHAR(1000);

-- Applying final index and metadata management
-- Note: Indexes are permitted per standard SQL migration requirements
CREATE INDEX idx_user_dept ON users_profiles(department_id);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);

-- Closing migration by updating administrative status of active users
UPDATE users_profiles SET is_active = TRUE WHERE username IS NOT NULL;
UPDATE projects SET status = 'in_progress' WHERE status = 'active';