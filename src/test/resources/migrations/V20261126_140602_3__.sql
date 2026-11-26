DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_developer;

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    priority INT DEFAULT 1,
    budget NUMERIC(12, 2),
    deadline DATE,
    department_code VARCHAR(10)
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    office_location VARCHAR(100),
    years_of_experience INT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users_profiles(id),
    role_in_project VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    estimated_hours INT,
    actual_hours INT,
    due_date DATE,
    assigned_to INT REFERENCES users_profiles(id),
    notes TEXT,
    complexity_score INT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    member_id INT REFERENCES project_members(id),
    start_date DATE,
    end_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON projects TO project_developer;
GRANT SELECT, UPDATE ON project_tasks TO project_developer;

INSERT INTO users_profiles (username, email, role, office_location, years_of_experience) VALUES ('admin_user', 'admin@corp.com', 'Manager', 'New York', 10);
INSERT INTO users_profiles (username, email, role, office_location, years_of_experience) VALUES ('dev_user', 'dev@corp.com', 'Developer', 'Remote', 3);

INSERT INTO projects (name, description, priority, budget, deadline) VALUES ('Alpha', 'Core System Upgrade', 5, 50000.00, '2025-12-31');
INSERT INTO projects (name, description, priority, budget, deadline) VALUES ('Beta', 'UI Refresh', 3, 25000.00, '2025-06-30');

INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (2, 2, 'Contributor');

INSERT INTO project_tasks (project_id, task_name, status, estimated_hours, complexity_score) VALUES (1, 'Database Migration', 'In Progress', 40, 8);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours, complexity_score) VALUES (1, 'Security Audit', 'Pending', 20, 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours, complexity_score) VALUES (2, 'Design Mockups', 'Completed', 15, 3);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours, complexity_score) VALUES (2, 'Frontend Implementation', 'In Progress', 60, 7);

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INT;

ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN status_active BOOLEAN DEFAULT TRUE;

ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP;

ALTER TABLE project_members ADD COLUMN hours_allocated INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_projects_name ON projects(name);
CREATE INDEX idx_tasks_status ON project_tasks(status);
CREATE INDEX idx_users_email ON users_profiles(email);
CREATE INDEX idx_project_members_user ON project_members(user_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);

GRANT USAGE ON SCHEMA public TO project_manager;
GRANT USAGE ON SCHEMA public TO project_developer;

ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Open';

INSERT INTO projects (name, description, priority) VALUES ('Gamma', 'Infrastructure Cleanup', 2);
INSERT INTO projects (name, description, priority) VALUES ('Delta', 'Compliance Check', 4);
INSERT INTO projects (name, description, priority) VALUES ('Epsilon', 'Research Phase', 1);

INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (3, 'Log Rotation', 'Open', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (3, 'Storage Reclaim', 'Open', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (4, 'Legal Review', 'Open', 30);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (5, 'Prototyping', 'Open', 100);

ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level INT;
ALTER TABLE users_profiles ADD COLUMN department VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN internal_id VARCHAR(20);

CREATE INDEX idx_projects_priority ON projects(priority);
CREATE INDEX idx_tasks_due_date ON project_tasks(due_date);

UPDATE projects SET risk_level = 1 WHERE priority > 3;
UPDATE projects SET risk_level = 2 WHERE priority <= 3;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_developer;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;