DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    department VARCHAR(50),
    employee_id INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT,
    PRIMARY KEY (project_id, user_id)
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON tasks TO app_user_read;
GRANT SELECT ON task_comments TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user_write;

INSERT INTO users (username, email, department) VALUES ('admin', 'admin@corp.com', 'IT');
INSERT INTO users (username, email, department) VALUES ('dev1', 'dev1@corp.com', 'Engineering');
INSERT INTO users (username, email, department) VALUES ('dev2', 'dev2@corp.com', 'Engineering');

INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Cloud Migration', 'Moving infrastructure to cloud', 1, 50000.00, 'in-progress');
INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Database Audit', 'Security audit for db', 1, 10000.00, 'planning');

INSERT INTO tasks (project_id, title, details, assigned_to, estimated_hours) VALUES (1, 'Setup VPC', 'Configure network layers', 2, 8.5);
INSERT INTO tasks (project_id, title, details, assigned_to, estimated_hours) VALUES (1, 'Migrate DB', 'Export and import data', 3, 24.0);
INSERT INTO tasks (project_id, title, details, assigned_to, estimated_hours) VALUES (2, 'Scan users', 'Check permission levels', 2, 4.0);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Starting initial VPC config');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Looks good, please proceed');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Export taking longer than expected');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Audit running on master node');

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Engineer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 3, 'Support Engineer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 2, 'Audit Lead');

ALTER TABLE users ADD COLUMN last_updated_by INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_user ON tasks(assigned_to);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);

INSERT INTO users (username, email, department) VALUES ('intern', 'intern@corp.com', 'Ops');
INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Legacy Cleanup', 'Deprecate old code', 1, 500.00, 'backlog');
INSERT INTO tasks (project_id, title, details, assigned_to, estimated_hours) VALUES (3, 'Cleanup files', 'Delete temporary dump files', 4, 1.0);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 4, 'Will handle this during off-hours');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 4, 'Intern Support');