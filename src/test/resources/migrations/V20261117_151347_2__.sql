DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'user',
    last_login TIMESTAMP,
    profile_data VARCHAR(1024)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description VARCHAR(2048),
    priority INTEGER,
    due_date DATE,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    log_message VARCHAR(1024),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    performed_by INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role VARCHAR(100),
    allocated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT ON task_logs TO project_manager;

GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT INSERT ON task_logs TO developer_user;

ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_logs ADD COLUMN system_reference VARCHAR(100);

INSERT INTO users (username, email, role, department) VALUES ('admin_user', 'admin@corp.com', 'admin', 'IT');
INSERT INTO users (username, email, role, department) VALUES ('dev_one', 'dev1@corp.com', 'developer', 'Engineering');

INSERT INTO projects (project_name, budget, status, owner_id) VALUES ('Alpha', 50000.00, 'active', 1);
INSERT INTO projects (project_name, budget, status, owner_id) VALUES ('Beta', 75000.00, 'planning', 1);

INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Setup DB', 1, 2);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Refactor Auth', 2, 2);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (2, 'Design API', 1, 2);

INSERT INTO task_logs (task_id, log_message, performed_by) VALUES (1, 'Database schema initialized', 2);
INSERT INTO task_logs (task_id, log_message, performed_by) VALUES (2, 'Auth module logic started', 2);

INSERT INTO project_assignments (project_id, user_id, assignment_role, allocated_hours) VALUES (1, 2, 'Lead Developer', 40);
INSERT INTO project_assignments (project_id, user_id, assignment_role, allocated_hours) VALUES (2, 2, 'Support', 20);

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN blocker_status SET DEFAULT FALSE;

COMMENT ON TABLE users IS 'Master table for all system users';
COMMENT ON TABLE projects IS 'Table containing project meta information';
COMMENT ON COLUMN projects.budget IS 'The total budget allocated for the project';
COMMENT ON COLUMN tasks.estimated_hours IS 'The time expected to complete the task';
COMMENT ON COLUMN task_logs.log_message IS 'Detailed description of the action taken';

INSERT INTO users (username, email, role, department) VALUES ('manager_one', 'manager1@corp.com', 'manager', 'Operations');
INSERT INTO users (username, email, role, department) VALUES ('dev_two', 'dev2@corp.com', 'developer', 'Engineering');
INSERT INTO projects (project_name, budget, status, owner_id) VALUES ('Gamma', 20000.00, 'archived', 3);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (3, 'Review Legacy Code', 3, 4);
INSERT INTO task_logs (task_id, log_message, performed_by) VALUES (3, 'Code review completed', 4);
INSERT INTO project_assignments (project_id, user_id, assignment_role, allocated_hours) VALUES (3, 4, 'Analyst', 10);

ALTER TABLE users ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN owner_department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;

VACUUM;