DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);
CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    priority INTEGER,
    status VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(100),
    hours_allocated INTEGER
);
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@corp.com', 'System Admin');
INSERT INTO users (username, email, full_name) VALUES ('dev1', 'dev1@corp.com', 'John Doe');
INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('Migration Alpha', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO tasks (project_id, title, description, assigned_to, priority, status) VALUES (1, 'Schema Design', 'Define table structures', 2, 1, 'Completed');
INSERT INTO tasks (project_id, title, description, assigned_to, priority, status) VALUES (1, 'Data Migration', 'Execute SQL scripts', 2, 1, 'In Progress');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Initial schema definition completed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Working on data migration scripts.');
INSERT INTO project_assignments (project_id, user_id, assigned_role, hours_allocated) VALUES (1, 2, 'Lead Developer', 160);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(250);
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN closed_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_milestones ADD COLUMN priority_score INTEGER;
ALTER TABLE department_members ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN tags VARCHAR(500);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE project_milestones ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(300);
ALTER TABLE department_members ADD COLUMN vacation_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE users ADD COLUMN timezone VARCHAR(100);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN qa_tester_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_milestones ADD COLUMN milestone_color VARCHAR(10);
ALTER TABLE department_members ADD COLUMN office_extension VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN internal_rate NUMERIC(10,2);
ALTER TABLE users ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_factor INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_milestones ADD COLUMN verification_step TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN target_release_version VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN allocation_start DATE;
ALTER TABLE users ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(1024);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE project_milestones ADD COLUMN owner_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;