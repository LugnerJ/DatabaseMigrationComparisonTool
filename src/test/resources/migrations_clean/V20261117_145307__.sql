DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS user_accounts;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE user_accounts (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department_code CHAR(5)
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    profile_bio TEXT,
    last_login_ip VARCHAR(45),
    login_count INTEGER DEFAULT 0,
    CONSTRAINT fk_user_meta FOREIGN KEY (user_id) REFERENCES user_accounts(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    estimated_end_date DATE,
    priority_level SMALLINT DEFAULT 0
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_title VARCHAR(250) NOT NULL,
    task_description TEXT,
    assigned_to_user_id INTEGER,
    status VARCHAR(50) DEFAULT 'OPEN',
    due_date TIMESTAMP WITH TIME ZONE,
    CONSTRAINT fk_project_tasks FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user_tasks FOREIGN KEY (assigned_to_user_id) REFERENCES user_accounts(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    author_user_id INTEGER NOT NULL,
    comment_body TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_task_comments FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    CONSTRAINT fk_author_comments FOREIGN KEY (author_user_id) REFERENCES user_accounts(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_description VARCHAR(100),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_assignment_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assignment_user FOREIGN KEY (user_id) REFERENCES user_accounts(user_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON user_accounts TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON user_accounts TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_level INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edited_by_user_id INTEGER;

INSERT INTO user_accounts (username, email, department_code) VALUES ('admin_manager', 'mgr@company.com', 'DEPT1');
INSERT INTO user_accounts (username, email, department_code) VALUES ('dev_user', 'dev@company.com', 'DEPT2');
INSERT INTO projects (project_name, budget, start_date, project_status) VALUES ('Migration Alpha', 50000.00, '2023-01-01', 'ACTIVE');
INSERT INTO projects (project_name, budget, start_date, project_status) VALUES ('Database Overhaul', 120000.00, '2023-06-01', 'PLANNED');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Schema Design', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'User Migration', 'PENDING');
INSERT INTO task_comments (task_id, author_user_id, comment_body) VALUES (1, 1, 'Initial phase started');
INSERT INTO project_assignments (project_id, user_id, role_description, is_lead) VALUES (1, 1, 'Project Manager', TRUE);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Backend Developer');

ANALYZE user_accounts;
ANALYZE projects;
ANALYZE project_tasks;
ANALYZE task_comments;
ANALYZE project_assignments;

COMMENT ON TABLE user_accounts IS 'Table storing core authentication data';
COMMENT ON COLUMN user_accounts.username IS 'Unique identifier for login';
COMMENT ON TABLE projects IS 'Stores high level project details';
COMMENT ON TABLE project_tasks IS 'Granular work items linked to projects';
COMMENT ON TABLE task_comments IS 'Discussion threads per task';
COMMENT ON TABLE project_assignments IS 'Mapping of personnel to project entities';
COMMENT ON COLUMN project_assignments.is_lead IS 'Flag indicating primary responsibility';