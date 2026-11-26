DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS readonly_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    department VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(20) DEFAULT 'todo',
    priority VARCHAR(10) DEFAULT 'medium'
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;

INSERT INTO users (username, email, bio, department) VALUES ('admin', 'admin@corp.com', 'System Admin', 'IT');
INSERT INTO users (username, email, bio, department) VALUES ('dev1', 'dev1@corp.com', 'Backend Developer', 'Engineering');
INSERT INTO users (username, email, bio, department) VALUES ('dev2', 'dev2@corp.com', 'Frontend Developer', 'Engineering');

INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Project Alpha', '2023-01-01', 50000.00, 1);
INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Project Beta', '2023-06-01', 75000.00, 1);

INSERT INTO project_members (project_id, user_id, role, is_lead) VALUES (1, 2, 'Developer', TRUE);
INSERT INTO project_members (project_id, user_id, role, is_lead) VALUES (1, 3, 'Designer', FALSE);

INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Setup Database', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 3, 'Create Mockups', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (2, 2, 'API Integration', 40);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER DEFAULT 1;

UPDATE users SET bio = 'Senior Backend Architect' WHERE username = 'dev1';
UPDATE projects SET status = 'in-progress' WHERE project_name = 'Project Alpha';
UPDATE project_tasks SET status = 'in-progress' WHERE task_name = 'Setup Database';

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);

INSERT INTO users (username, email, bio, department) VALUES ('guest1', 'guest1@ext.com', 'External Partner', 'External');
INSERT INTO users (username, email, bio, department) VALUES ('guest2', 'guest2@ext.com', 'External Partner', 'External');
INSERT INTO users (username, email, bio, department) VALUES ('manager_hr', 'hr@corp.com', 'HR Manager', 'HR');
INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Project Gamma', '2024-01-01', 10000.00, 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (3, 6, 'HR Onboarding', 5);

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_members ADD COLUMN availability_percentage INTEGER DEFAULT 100;

UPDATE projects SET internal_code = 'PX-001' WHERE project_name = 'Project Alpha';
UPDATE projects SET internal_code = 'PX-002' WHERE project_name = 'Project Beta';
UPDATE projects SET internal_code = 'PX-003' WHERE project_name = 'Project Gamma';

DELETE FROM project_tasks WHERE status = 'archived';
DELETE FROM users WHERE username = 'unknown_user';

COMMIT;