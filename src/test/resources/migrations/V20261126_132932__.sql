DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_generator;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    bio TEXT,
    preferences TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES app_users(user_id),
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES app_users(user_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON app_users TO service_app;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;

GRANT SELECT ON app_users TO report_generator;
GRANT SELECT ON projects TO report_generator;
GRANT SELECT ON project_tasks TO report_generator;

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO app_users (username, email) VALUES ('dev_user_01', 'dev01@internal.corp');

INSERT INTO projects (owner_id, project_name, budget, start_date, status) 
VALUES (1, 'Alpha Migration', 50000.00, '2023-01-01', 'IN_PROGRESS');

INSERT INTO project_tasks (project_id, assigned_user_id, task_description, priority)
VALUES (1, 2, 'Initial Schema Design', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_description, priority)
VALUES (1, 2, 'Data Migration Scripts', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_description, priority)
VALUES (1, 2, 'User Permission Audit', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_description, priority)
VALUES (1, 2, 'Performance Testing', 4);

INSERT INTO project_tasks (project_id, assigned_user_id, task_description, priority)
VALUES (1, 2, 'System Integration', 5);

INSERT INTO project_tasks (project_id, assigned_user_id, task_description, priority)
VALUES (1, 2, 'Security Hardening', 6);

INSERT INTO project_tasks (project_id, assigned_user_id, task_description, priority)
VALUES (1, 2, 'Documentation Review', 7);

INSERT INTO project_tasks (project_id, assigned_user_id, task_description, priority)
VALUES (1, 2, 'Final Deployment', 8);

ALTER TABLE app_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE app_users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN department_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE users_profiles ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN language_code VARCHAR(5);
ALTER TABLE app_users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;

UPDATE app_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET department_code = 'ENG-001' WHERE project_name = 'Alpha Migration';
UPDATE project_tasks SET estimated_hours = 40 WHERE priority = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE priority = 2;
UPDATE project_tasks SET estimated_hours = 20 WHERE priority = 3;

COMMENT ON TABLE app_users IS 'Core storage for system users';
COMMENT ON TABLE projects IS 'Project management master table';
COMMENT ON COLUMN projects.budget IS 'Total allocated budget in USD';

SELECT count(*) FROM app_users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;

SELECT * FROM app_users;
SELECT * FROM projects;
SELECT * FROM project_tasks;

INSERT INTO app_users (username, email) VALUES ('temp_user', 'temp@internal.corp');
UPDATE app_users SET login_count = login_count + 1 WHERE username = 'admin_user';
DELETE FROM app_users WHERE username = 'temp_user';

SELECT username, email FROM app_users WHERE is_active = TRUE;
SELECT project_name, budget FROM projects WHERE status = 'IN_PROGRESS';
SELECT task_description FROM project_tasks WHERE is_completed = FALSE ORDER BY priority DESC;