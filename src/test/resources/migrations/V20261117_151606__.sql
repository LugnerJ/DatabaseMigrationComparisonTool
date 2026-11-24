DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_system(user_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    comments TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_system TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON users_system TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE(is_completed, actual_hours, comments) ON project_tasks TO developer_user;

INSERT INTO users_system (username, email, role_name) VALUES ('admin_manager', 'admin@corp.com', 'admin');
INSERT INTO users_system (username, email, role_name) VALUES ('dev_one', 'dev1@corp.com', 'developer');
INSERT INTO users_system (username, email, role_name) VALUES ('dev_two', 'dev2@corp.com', 'developer');

INSERT INTO projects (project_name, description, budget, start_date, status, owner_id)
VALUES ('Alpha Migration', 'Database migration project', 50000.00, '2023-01-01', 'In-Progress', 1);

INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 2, 'Lead Dev');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 3, 'Junior Dev');

INSERT INTO project_tasks (project_id, assigned_to, title, priority, deadline, estimated_hours)
VALUES (1, 2, 'Setup Schema', 1, '2023-02-01 17:00:00', 40);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, deadline, estimated_hours)
VALUES (1, 3, 'Documentation', 2, '2023-02-15 17:00:00', 20);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, deadline, estimated_hours)
VALUES (1, 2, 'Optimization', 3, '2023-03-01 17:00:00', 60);

ALTER TABLE users_system ADD COLUMN department VARCHAR(100);
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users_system ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_system ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_logs TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;

COMMENT ON TABLE users_system IS 'Storage for all internal employee accounts';
COMMENT ON TABLE projects IS 'Main tracking table for company projects';
COMMENT ON COLUMN projects.budget IS 'The total allocation for the project';
COMMENT ON COLUMN project_tasks.priority IS '1 for High, 2 for Medium, 3 for Low';
COMMENT ON TABLE project_tasks IS 'Detailed list of tasks for every project';

INSERT INTO project_tasks (project_id, assigned_to, title, priority, deadline, estimated_hours, tag)
VALUES (1, 3, 'Legacy Data Import', 1, '2023-04-01 12:00:00', 100, 'IMPORT');

UPDATE users_system SET department = 'Engineering' WHERE username = 'admin_manager';
UPDATE users_system SET department = 'DevTeam' WHERE role_name = 'developer';

SELECT count(*) FROM users_system;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;

CREATE TABLE audit_log_temp (
    log_id SERIAL PRIMARY KEY,
    operation_type VARCHAR(10),
    table_name VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log_temp (operation_type, table_name) VALUES ('INSERT', 'projects');
INSERT INTO audit_log_temp (operation_type, table_name) VALUES ('INSERT', 'users_system');
INSERT INTO audit_log_temp (operation_type, table_name) VALUES ('UPDATE', 'users_system');

DROP TABLE audit_log_temp;