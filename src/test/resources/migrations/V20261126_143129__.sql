DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_read_user;
DROP USER IF EXISTS app_write_user;

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    internal_rating INTEGER DEFAULT 0,
    department_code VARCHAR(50),
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_app(user_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500),
    description TEXT,
    assigned_to INTEGER REFERENCES users_app(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    log_entry TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER REFERENCES users_app(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_description TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users_app TO app_read_user;
GRANT SELECT ON projects TO app_read_user;
GRANT SELECT ON tasks TO app_read_user;
GRANT SELECT ON task_logs TO app_read_user;
GRANT SELECT ON project_assignments TO app_read_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON users_app TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_logs TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_write_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_read_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_write_user;

ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN configuration_data TEXT;
ALTER TABLE tasks ADD COLUMN metadata_info TEXT;
ALTER TABLE task_logs ADD COLUMN extra_details TEXT;

INSERT INTO users_app (username, email, internal_rating, department_code) VALUES ('admin_user', 'admin@corp.com', 10, 'IT');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'active');
INSERT INTO tasks (title, project_id) VALUES ('Initial Setup', 1);

INSERT INTO users_app (username, email, internal_rating, department_code) VALUES ('user_dev_1', 'dev1@corp.com', 5, 'ENG');
INSERT INTO users_app (username, email, internal_rating, department_code) VALUES ('user_dev_2', 'dev2@corp.com', 6, 'ENG');
INSERT INTO users_app (username, email, internal_rating, department_code) VALUES ('user_ops_1', 'ops1@corp.com', 7, 'OPS');

INSERT INTO projects (project_name, budget, status, priority) VALUES ('Security Audit', 20000.00, 'planned', 2);
INSERT INTO projects (project_name, budget, status, priority) VALUES ('Legacy Cleanup', 15000.00, 'active', 3);

INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Write Documentation', 1, 40);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Code Review', 1, 20);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Performance Tuning', 1, 100);

INSERT INTO task_logs (task_id, log_entry) VALUES (1, 'Started migration phase');
INSERT INTO task_logs (task_id, log_entry) VALUES (2, 'Reviewing pull requests');

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 3, 'Assistant Developer');

ALTER TABLE users_app ALTER COLUMN username TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(500);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(1000);

-- Finalizing infrastructure
COMMENT ON TABLE users_app IS 'Stores all internal system users';
COMMENT ON TABLE projects IS 'Tracks project financial and status data';
COMMENT ON TABLE tasks IS 'Individual work items assigned to users';

CREATE INDEX idx_user_email ON users_app(email);
CREATE INDEX idx_task_due ON tasks(due_date);
CREATE INDEX idx_project_status ON projects(status);