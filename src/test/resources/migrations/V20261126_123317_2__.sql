DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_viewer;
CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    deadline TIMESTAMP WITH TIME ZONE,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'pending',
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT DEFAULT 'contributor'
);
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Alpha', 50000.00, 1);
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Initial Setup', 5, 'in-progress');
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_memberships TO app_manager;
GRANT SELECT ON TABLE users TO app_viewer;
GRANT SELECT ON TABLE projects TO app_viewer;
GRANT SELECT ON TABLE tasks TO app_viewer;
GRANT SELECT ON TABLE project_memberships TO app_viewer;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN department TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN last_modified TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_memberships ADD COLUMN joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_memberships_project ON project_memberships(project_id);
CREATE INDEX idx_memberships_user ON project_memberships(user_id);
INSERT INTO users (username, email, bio) VALUES ('dev_one', 'dev1@example.com', 'Backend Developer');
INSERT INTO users (username, email, bio) VALUES ('dev_two', 'dev2@example.com', 'Frontend Developer');
INSERT INTO projects (project_name, budget, owner_id, department) VALUES ('Beta', 25000.00, 1, 'Engineering');
INSERT INTO tasks (project_id, title, priority, status, estimated_hours) VALUES (2, 'Design System', 3, 'pending', 40);
INSERT INTO project_memberships (project_id, user_id, role_name) VALUES (1, 2, 'lead');
INSERT INTO project_memberships (project_id, user_id, role_name) VALUES (2, 3, 'contributor');
UPDATE projects SET budget = budget + 1000 WHERE project_name = 'Alpha';
UPDATE tasks SET status = 'completed' WHERE title = 'Initial Setup';
ALTER TABLE users ADD COLUMN internal_code UUID DEFAULT gen_random_uuid();
ALTER TABLE projects ADD COLUMN category TEXT DEFAULT 'general';
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER DEFAULT 1;
ALTER TABLE project_memberships ADD COLUMN permissions_level INTEGER DEFAULT 1;
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_projects_name ON projects(project_name);
INSERT INTO tasks (project_id, title, priority, status, estimated_hours, actual_hours) VALUES (1, 'Refactor DB', 2, 'pending', 20, 0);
UPDATE tasks SET actual_hours = 5 WHERE title = 'Refactor DB';
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN location TEXT;
ALTER TABLE tasks ADD COLUMN description TEXT;
ALTER TABLE project_memberships ADD COLUMN invite_token TEXT;
CREATE INDEX idx_tasks_priority ON tasks(priority);
CREATE INDEX idx_projects_department ON projects(department);
CREATE INDEX idx_users_active ON users(is_active);
INSERT INTO users (username, email, bio) VALUES ('tester_one', 'test1@example.com', 'QA Engineer');
INSERT INTO projects (project_name, budget, owner_id, department) VALUES ('Gamma', 15000.00, 1, 'QA');
INSERT INTO tasks (project_id, title, priority, status) VALUES (3, 'Regression Suite', 4, 'pending');
INSERT INTO project_memberships (project_id, user_id, role_name) VALUES (3, 4, 'tester');
UPDATE projects SET is_archived = TRUE WHERE project_name = 'Beta';
ALTER TABLE users ADD COLUMN office_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE tasks ADD COLUMN deadline_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_memberships ADD COLUMN access_granted BOOLEAN DEFAULT TRUE;
CREATE INDEX idx_tasks_deadline ON tasks(deadline_date);
CREATE INDEX idx_projects_client ON projects(client_name);
CREATE INDEX idx_users_office ON users(office_id);
INSERT INTO users (username, email, bio) VALUES ('manager_one', 'm1@example.com', 'Project Manager');
INSERT INTO projects (project_name, budget, owner_id, department) VALUES ('Delta', 100000.00, 5, 'Management');
INSERT INTO tasks (project_id, title, priority, status) VALUES (4, 'Strategy Meeting', 5, 'pending');
INSERT INTO project_memberships (project_id, user_id, role_name) VALUES (4, 5, 'admin');
UPDATE projects SET budget = budget * 1.1 WHERE department = 'Engineering';
ALTER TABLE users ADD COLUMN employment_status TEXT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_memberships ADD COLUMN notes TEXT;
CREATE INDEX idx_tasks_dependency ON tasks(dependency_id);
CREATE INDEX idx_projects_category ON projects(category);
CREATE INDEX idx_users_status ON users(employment_status);
ANALYZE users;
ANALYZE projects;
ANALYZE tasks;
ANALYZE project_memberships;
VACUUM ANALYZE;