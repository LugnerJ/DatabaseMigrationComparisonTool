DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    internal_department VARCHAR(100),
    security_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_rank INTEGER,
    estimated_hours INTEGER,
    assigned_to_user_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(50),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON users_profiles TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO users_profiles (username, email, internal_department) VALUES ('admin_manager', 'manager@company.com', 'Management');
INSERT INTO users_profiles (username, email, internal_department) VALUES ('dev_lead', 'dev@company.com', 'Engineering');

INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Alpha Platform', '2024-01-01', 50000.00, 1);
INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Beta Migration', '2024-02-15', 75000.00, 1);

INSERT INTO project_tasks (project_id, task_description, priority_rank, assigned_to_user_id) VALUES (1, 'Initialize Database Schema', 1, 2);
INSERT INTO project_tasks (project_id, task_description, priority_rank, assigned_to_user_id) VALUES (1, 'Configure Networking', 2, 2);
INSERT INTO project_tasks (project_id, task_description, priority_rank, assigned_to_user_id) VALUES (2, 'API Integration', 1, 2);

INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Initial phase looks good.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 2, 'Working on the migration script now.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Network configuration pending approval.');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Senior Engineer');

ALTER TABLE users_profiles ADD COLUMN active_session_token VARCHAR(256);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_billing_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;

UPDATE users_profiles SET preferred_language = 'en-US' WHERE username = 'admin_manager';
UPDATE users_profiles SET preferred_language = 'en-GB' WHERE username = 'dev_lead';
UPDATE project_tasks SET due_date = '2024-12-31' WHERE priority_rank = 1;
UPDATE projects SET client_reference_id = 'CL-001' WHERE project_name = 'Alpha Platform';

-- Additional maintenance logic
ALTER TABLE users_profiles ALTER COLUMN account_status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN is_flagged SET DEFAULT FALSE;

-- Ensure constraints integrity check placeholder
COMMENT ON TABLE users_profiles IS 'Stores all user authentication and profile data';
COMMENT ON TABLE projects IS 'Tracks project lifecycle and budget information';
COMMENT ON TABLE project_tasks IS 'Granular tracking of development tasks';
COMMENT ON TABLE task_comments IS 'Communication logs per task';
COMMENT ON TABLE project_assignments IS 'Mapping of personnel to project initiatives';

-- Final verification inserts
INSERT INTO users_profiles (username, email, internal_department) VALUES ('qa_tester', 'qa@company.com', 'QA');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 3, 'QA Analyst');