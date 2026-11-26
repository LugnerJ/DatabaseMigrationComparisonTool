DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(20) DEFAULT 'user'
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users_system(user_id),
    dept_id INT REFERENCES departments(dept_id),
    join_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status_code INT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users_system(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT DEFAULT 1,
    estimated_hours INT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users_system(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_system(user_id),
    role_description VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_system TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;

GRANT SELECT ON users_system TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO users_system (username, email, role_name) VALUES ('admin', 'admin@corp.com', 'admin');
INSERT INTO users_system (username, email, role_name) VALUES ('dev_one', 'dev1@corp.com', 'developer');
INSERT INTO departments (dept_name, location_code) VALUES ('Engineering', 'HQ-01');
INSERT INTO departments (dept_name, location_code) VALUES ('Design', 'HQ-02');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Alpha Migration', 50000.00, '2023-01-01');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Beta Refactor', 75000.00, '2023-02-01');
INSERT INTO team_members (user_id, dept_id) VALUES (1, 1);
INSERT INTO team_members (user_id, dept_id) VALUES (2, 1);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Setup Database', 1);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Create Migration Script', 2);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (2, 2, 'API Documentation', 3);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Owner');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial task assigned');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Working on schema');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Drafting SQL');

ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP;
ALTER TABLE team_members ADD COLUMN designation VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE team_members ADD COLUMN office_floor INT;
ALTER TABLE project_assignments ADD COLUMN allocation_pct INT;
ALTER TABLE task_comments ADD COLUMN visibility_flag INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE users_system ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_id INT;
ALTER TABLE team_members ADD COLUMN remote_access BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN started_on DATE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE users_system ADD COLUMN address_line TEXT;
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE tasks ADD COLUMN completion_status VARCHAR(20);
ALTER TABLE team_members ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE users_system ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(100);
ALTER TABLE team_members ADD COLUMN skills TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE users_system ADD COLUMN avatar_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE team_members ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score FLOAT;