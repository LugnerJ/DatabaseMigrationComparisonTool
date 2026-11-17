DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_readonly;

CREATE TABLE users_app (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users_app(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users_app(id),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users_app(id),
    content TEXT,
    comment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_app(id),
    role VARCHAR(100),
    joined_date DATE
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE users_app TO app_user_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_user_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_user_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_user_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_user_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_admin;

GRANT SELECT ON TABLE users_app TO app_user_readonly;
GRANT SELECT ON TABLE projects TO app_user_readonly;
GRANT SELECT ON TABLE tasks TO app_user_readonly;
GRANT SELECT ON TABLE task_comments TO app_user_readonly;
GRANT SELECT ON TABLE project_assignments TO app_user_readonly;

INSERT INTO users_app (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (name, owner_id, budget, status) VALUES ('Migration Project', 1, 50000.00, 'active');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initial Setup', 1);

INSERT INTO users_app (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO users_app (username, email) VALUES ('qa_user', 'qa@example.com');
INSERT INTO users_app (username, email) VALUES ('manager_user', 'manager@example.com');
INSERT INTO users_app (username, email) VALUES ('support_user', 'support@example.com');

INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 3, 'QA');

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Started working on schema');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 3, 'Pending review');

ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;

INSERT INTO users_app (username, email) SELECT 'bulk_user_' || i, 'bulk_' || i || '@example.com' FROM generate_series(1, 20) s(i);

INSERT INTO projects (name, owner_id, budget, status) VALUES ('Project B', 1, 10000.00, 'planning');
INSERT INTO projects (name, owner_id, budget, status) VALUES ('Project C', 1, 25000.00, 'active');

INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Task B1', 2, 10);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (3, 'Task C1', 3, 20);

INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 4, 'Planning phase initiated');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 5, 'Resource allocation done');

ALTER TABLE tasks ADD COLUMN tags TEXT[];

INSERT INTO project_assignments (project_id, user_id, role) SELECT 2, i, 'Contributor' FROM generate_series(6, 10) s(i);

INSERT INTO tasks (project_id, title, priority, estimated_hours) SELECT 3, 'Bulk Task ' || i, 1, 5 FROM generate_series(1, 10) s(i);

UPDATE projects SET status = 'completed' WHERE id = 1;

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Project completed successfully');

ALTER TABLE projects ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

INSERT INTO users_app (username, email) VALUES ('archived_user', 'archive@example.com');

ALTER TABLE tasks ADD COLUMN complexity_level INTEGER DEFAULT 1;

UPDATE tasks SET complexity_level = 5 WHERE priority > 2;

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Final documentation attached');

INSERT INTO projects (name, owner_id, budget, status) VALUES ('Audit Project', 1, 0.00, 'closed');

ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20) DEFAULT 'pending';

INSERT INTO users_app (username, email) VALUES ('external_partner', 'partner@example.com');

ALTER TABLE project_assignments ADD COLUMN access_level INTEGER DEFAULT 1;

INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 4, 'Audit check initiated');

ALTER TABLE tasks ADD COLUMN resolution_date TIMESTAMP WITH TIME ZONE;

INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Cleanup task', 1);

INSERT INTO project_assignments (project_id, user_id, role) VALUES (3, 25, 'Guest');

INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 5, 'Finalizing report');

UPDATE projects SET status = 'archived' WHERE id = 3;

INSERT INTO users_app (username, email) VALUES ('temp_user', 'temp@example.com');

ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Migration script completed.');