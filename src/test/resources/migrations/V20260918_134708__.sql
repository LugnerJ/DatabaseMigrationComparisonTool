DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    user_metadata TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'draft',
    priority INTEGER DEFAULT 0,
    is_public BOOLEAN DEFAULT FALSE,
    version_id INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER DEFAULT 1,
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity VARCHAR(20),
    tags TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_user;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_project_members_project ON project_members(project_id);
CREATE INDEX idx_project_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_project_tasks_assigned ON project_tasks(assigned_to);

INSERT INTO users (username, email, user_metadata) VALUES ('admin', 'admin@system.local', 'Superuser account');
INSERT INTO projects (owner_id, project_name, description, status) VALUES (1, 'Initial Project', 'Migration test project', 'active');
INSERT INTO project_tasks (project_id, title, details, severity) VALUES (1, 'Setup DB', 'Initialize migration scripts', 'high');

ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN department_id INTEGER;

INSERT INTO users (username, email, user_metadata) VALUES ('tester_one', 'test1@system.local', 'QA Lead');
INSERT INTO users (username, email, user_metadata) VALUES ('tester_two', 'test2@system.local', 'QA Analyst');
INSERT INTO users (username, email, user_metadata) VALUES ('dev_one', 'dev1@system.local', 'Backend Dev');
INSERT INTO users (username, email, user_metadata) VALUES ('dev_two', 'dev2@system.local', 'Frontend Dev');
INSERT INTO users (username, email, user_metadata) VALUES ('manager_one', 'mgr1@system.local', 'Project Manager');

INSERT INTO projects (owner_id, project_name, description, status, budget) VALUES (1, 'Alpha', 'Alpha project description', 'in-progress', 50000.00);
INSERT INTO projects (owner_id, project_name, description, status, budget) VALUES (1, 'Beta', 'Beta project description', 'planning', 75000.00);

INSERT INTO project_tasks (project_id, title, details, severity, priority_score) VALUES (2, 'Alpha Task 1', 'Detail for alpha task', 'medium', 10);
INSERT INTO project_tasks (project_id, title, details, severity, priority_score) VALUES (2, 'Alpha Task 2', 'Detail for alpha task 2', 'low', 5);
INSERT INTO project_tasks (project_id, title, details, severity, priority_score) VALUES (3, 'Beta Task 1', 'Detail for beta task', 'critical', 50);

UPDATE projects SET status = 'active' WHERE project_name = 'Beta';
UPDATE users SET is_active = FALSE WHERE username = 'tester_two';

GRANT ALL PRIVILEGES ON TABLE users TO service_user;
GRANT ALL PRIVILEGES ON TABLE projects TO service_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO service_user;
GRANT ALL PRIVILEGES ON TABLE project_members TO service_user;

CREATE INDEX idx_project_tasks_status ON project_tasks(is_completed);
CREATE INDEX idx_users_email ON users(email);

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(300);

INSERT INTO project_members (project_id, user_id, role, access_level) VALUES (2, 2, 'member', 2);
INSERT INTO project_members (project_id, user_id, role, access_level) VALUES (3, 3, 'member', 2);
INSERT INTO project_members (project_id, user_id, role, access_level) VALUES (2, 4, 'contributor', 1);

UPDATE project_tasks SET completion_percentage = 25 WHERE severity = 'high';
UPDATE project_tasks SET completion_percentage = 100 WHERE severity = 'critical';

DELETE FROM project_tasks WHERE title = 'Cleanup';
DELETE FROM users WHERE username = 'deleted_user_placeholder';

INSERT INTO users (username, email, user_metadata) VALUES ('temp_user', 'temp@system.local', 'Temporary account');
UPDATE users SET phone_number = '555-0101' WHERE username = 'admin';
UPDATE users SET phone_number = '555-0102' WHERE username = 'dev_one';

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20) DEFAULT 'N/A';
ALTER TABLE project_members ADD COLUMN note TEXT;

INSERT INTO project_tasks (project_id, title, details, severity, priority_score) VALUES (3, 'Beta Task 2', 'Secondary beta task', 'medium', 20);
UPDATE project_tasks SET details = 'Updated details for high priority task' WHERE priority_score > 40;