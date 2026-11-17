DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS read_only_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    bio TEXT,
    location VARCHAR(100),
    preferences JSON,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority SMALLINT DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'open',
    estimated_hours INTEGER
);

CREATE ROLE read_only_role;
CREATE ROLE manager_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users TO read_only_role;
GRANT SELECT ON user_profiles TO read_only_role;
GRANT SELECT ON projects TO read_only_role;
GRANT SELECT ON project_members TO read_only_role;
GRANT SELECT ON project_tasks TO read_only_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;

GRANT read_only_role TO app_user;
GRANT manager_role TO app_user;

INSERT INTO users (username, email, account_level) VALUES ('admin_user', 'admin@company.com', 10);
INSERT INTO users (username, email, account_level) VALUES ('dev_user', 'dev@company.com', 5);
INSERT INTO projects (name, description, budget, status) VALUES ('Migration Alpha', 'Internal database restructure', 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Schema Design', 3, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Data Migration', 2, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Testing', 1, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Deployment', 3, 5);

ALTER TABLE users ADD COLUMN last_modified TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level SMALLINT;
ALTER TABLE user_profiles ADD COLUMN internal_notes TEXT;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);

UPDATE projects SET priority_level = 1 WHERE name = 'Migration Alpha';
UPDATE project_tasks SET status = 'in_progress' WHERE title = 'Schema Design';

INSERT INTO user_profiles (user_id, bio, location) VALUES (1, 'System Administrator', 'Datacenter A');
INSERT INTO user_profiles (user_id, bio, location) VALUES (2, 'Lead Developer', 'Office B');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Contributor');

CREATE INDEX idx_tasks_due_date ON project_tasks(due_date);
CREATE INDEX idx_projects_budget ON projects(budget);

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);

UPDATE projects SET category = 'Engineering';
UPDATE users SET phone_number = '555-0100' WHERE username = 'admin_user';

COMMENT ON TABLE users IS 'Master table for all system users';
COMMENT ON TABLE projects IS 'Tracking for all active development projects';
COMMENT ON COLUMN projects.budget IS 'Project budget in USD';

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Post-Migration Review', 1, 8);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Documentation', 2, 12);

UPDATE project_tasks SET status = 'completed' WHERE title = 'Schema Design';

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;