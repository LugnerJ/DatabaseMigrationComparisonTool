DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS auditor_user;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    rank_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    budget_code VARCHAR(20),
    start_date DATE NOT NULL,
    end_date DATE,
    status_code VARCHAR(10) DEFAULT 'OPEN',
    manager_id INTEGER REFERENCES users_system(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_description VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200) NOT NULL,
    priority_level INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users_system(user_id),
    deadline_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_system(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignment_details VARCHAR(500),
    effective_date DATE DEFAULT CURRENT_DATE,
    assignment_status VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON users_system TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON users_system TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_members TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;
GRANT SELECT ON task_comments TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;

ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN urgency_flag BOOLEAN DEFAULT FALSE;

INSERT INTO users_system (username, email, department, rank_level) VALUES ('admin_proc', 'proc@example.com', 'Operations', 5);
INSERT INTO users_system (username, email, department, rank_level) VALUES ('auditor_main', 'audit@example.com', 'Compliance', 3);

INSERT INTO projects (project_name, description, start_date, status_code, project_type) VALUES ('Alpha System', 'Upgrade core backend', '2023-01-01', 'ACTIVE', 'INFRA');
INSERT INTO projects (project_name, description, start_date, status_code, project_type) VALUES ('Beta Client', 'Integrate mobile app', '2023-03-15', 'PLANNED', 'DEV');

INSERT INTO project_tasks (project_id, task_title, priority_level, estimated_hours, task_category) VALUES (1, 'Migrate Database', 1, 40.00, 'DBA');
INSERT INTO project_tasks (project_id, task_title, priority_level, estimated_hours, task_category) VALUES (1, 'Refactor API', 2, 25.50, 'CODE');

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial migration script prepared');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 1, 'Waiting for API specs');

INSERT INTO project_assignments (project_id, assignment_details, assignment_status) VALUES (1, 'Resource allocation for DBA migration', 'PENDING');

ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN last_reviewed_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN error_log_path VARCHAR(255);
ALTER TABLE users_system ADD COLUMN hire_date DATE;
ALTER TABLE users_system ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN priority_value INTEGER DEFAULT 0;

UPDATE projects SET progress_percentage = 10.50 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 5.00 WHERE project_id = 2;
UPDATE project_tasks SET urgency_flag = TRUE WHERE priority_level > 2;

CREATE TABLE audit_log_table (
    log_id SERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    event_description VARCHAR(500),
    actor_id INTEGER
);

INSERT INTO audit_log_table (event_description, actor_id) VALUES ('System initialization completed', 1);
INSERT INTO audit_log_table (event_description, actor_id) VALUES ('Initial permissions configured', 1);