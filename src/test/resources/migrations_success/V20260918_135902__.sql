DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100),
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    assignee_id INTEGER REFERENCES users(id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON users TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev_user', 'dev@corp.com', 'developer');
INSERT INTO projects (name, description, budget, start_date, owner_id) VALUES ('Alpha', 'Project Alpha', 10000.00, '2023-01-01', 1);
INSERT INTO projects (name, description, budget, start_date, owner_id) VALUES ('Beta', 'Project Beta', 20000.00, '2023-02-01', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assignee_id) VALUES (1, 'Setup DB', 1, 'IN_PROGRESS', 2);
INSERT INTO project_tasks (project_id, title, priority, status, assignee_id) VALUES (1, 'Configure Server', 2, 'TODO', 2);
INSERT INTO project_tasks (project_id, title, priority, status, assignee_id) VALUES (2, 'Design API', 1, 'DONE', 2);
INSERT INTO project_tasks (project_id, title, priority, status, assignee_id) VALUES (2, 'Write Tests', 3, 'TODO', 2);
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (2, 2, 'Contributor');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

UPDATE users SET department = 'IT' WHERE username = 'admin_user';
UPDATE users SET department = 'Engineering' WHERE username = 'dev_user';
UPDATE projects SET category = 'Software' WHERE name = 'Alpha';
UPDATE projects SET category = 'Research' WHERE name = 'Beta';
UPDATE project_tasks SET estimated_hours = 10 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 5 WHERE id = 3;
UPDATE project_tasks SET estimated_hours = 15 WHERE id = 4;
UPDATE project_members SET hours_allocated = 40 WHERE project_id = 1;
UPDATE project_members SET hours_allocated = 20 WHERE project_id = 2;

CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_project_name ON projects(name);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assignee_id);
CREATE INDEX idx_member_project ON project_members(project_id);

INSERT INTO users (username, email, role, department) VALUES ('qa_tester', 'qa@corp.com', 'qa', 'Quality');
INSERT INTO projects (name, description, budget, start_date, owner_id, category) VALUES ('Gamma', 'Project Gamma', 5000.00, '2023-03-01', 1, 'Testing');
INSERT INTO project_tasks (project_id, title, priority, status, assignee_id, estimated_hours) VALUES (3, 'Run Regression', 1, 'TODO', 3, 8);
INSERT INTO project_members (project_id, user_id, role_in_project, hours_allocated) VALUES (3, 3, 'QA', 8);

ALTER TABLE users RENAME COLUMN department TO team;
ALTER TABLE projects RENAME COLUMN category TO project_type;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

UPDATE projects SET priority_level = 'High' WHERE id = 1;
UPDATE projects SET priority_level = 'Medium' WHERE id = 2;
UPDATE projects SET priority_level = 'Low' WHERE id = 3;
UPDATE users SET phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE users SET phone_number = '555-0102' WHERE username = 'dev_user';
UPDATE users SET phone_number = '555-0103' WHERE username = 'qa_tester';
UPDATE project_tasks SET complexity_score = 5 WHERE id = 1;
UPDATE project_tasks SET complexity_score = 3 WHERE id = 2;
UPDATE project_tasks SET complexity_score = 8 WHERE id = 3;
UPDATE project_tasks SET complexity_score = 2 WHERE id = 4;
UPDATE project_tasks SET complexity_score = 4 WHERE id = 5;

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN is_archived SET DEFAULT FALSE;

CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_user_role ON users(role);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_project_type ON projects(project_type);

COMMIT;