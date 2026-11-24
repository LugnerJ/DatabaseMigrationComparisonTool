DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id INT PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    rank_level INT DEFAULT 1,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_score INT,
    manager_id INT
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    assigned_user INT REFERENCES users_profiles(user_id),
    completion_percentage INT,
    estimated_hours INT
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES users_profiles(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    reaction_count INT DEFAULT 0
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_profiles(user_id),
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

INSERT INTO users_profiles (user_id, username, email, department) VALUES (1, 'admin_user', 'admin@corp.com', 'IT');
INSERT INTO projects (project_id, project_name, budget, status) VALUES (101, 'Alpha Migration', 50000.00, 'IN_PROGRESS');

GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN thread_depth INT DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN security_clearance INT DEFAULT 0;

INSERT INTO users_profiles (user_id, username, email, department, internal_code, office_location) VALUES (2, 'dev_one', 'dev1@corp.com', 'Engineering', 'D001', 'Floor 2');
INSERT INTO users_profiles (user_id, username, email, department, internal_code, office_location) VALUES (3, 'dev_two', 'dev2@corp.com', 'Engineering', 'D002', 'Floor 3');

INSERT INTO project_assignments (assignment_id, project_id, user_id, role_title, is_lead) VALUES (1, 101, 2, 'Lead Developer', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_title) VALUES (2, 101, 3, 'Backend Engineer');

INSERT INTO tasks (task_id, project_id, task_title, description, severity_level, completion_percentage) VALUES (1001, 101, 'Setup DB', 'Initialize migration scripts', 'High', 100);
INSERT INTO tasks (task_id, project_id, task_title, description, severity_level, completion_percentage) VALUES (1002, 101, 'Review Schema', 'Check table structures', 'Medium', 50);

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, thread_depth) VALUES (5001, 1001, 2, 'Migration initiated successfully', 1);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, thread_depth) VALUES (5002, 1001, 3, 'Looks good to me', 2);

ALTER TABLE projects ADD COLUMN audit_trail_id INT;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN fiscal_year INT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blockers_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(20);
ALTER TABLE tasks ADD COLUMN deployment_window TIMESTAMP;
ALTER TABLE tasks ADD COLUMN owner_team VARCHAR(50);

ALTER TABLE users_profiles ADD COLUMN manager_id INT;
ALTER TABLE users_profiles ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN languages_spoken TEXT;

ALTER TABLE project_assignments ADD COLUMN hours_allocated INT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE project_assignments ADD COLUMN supervisor_comment TEXT;
ALTER TABLE project_assignments ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN internal_training_date DATE;

ALTER TABLE task_comments ADD COLUMN attachments_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reference_url TEXT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN system_log_id INT;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;