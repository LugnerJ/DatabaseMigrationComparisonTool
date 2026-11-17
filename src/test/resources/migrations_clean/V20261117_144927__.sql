DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance INTEGER DEFAULT 0,
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    profile_bio TEXT,
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(20) UNIQUE NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    budget INTEGER DEFAULT 0,
    location VARCHAR(200),
    is_operational BOOLEAN DEFAULT TRUE,
    foundation_date DATE,
    internal_notes TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    allocated_funds INTEGER DEFAULT 0,
    is_public BOOLEAN DEFAULT FALSE,
    project_description TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER DEFAULT 0,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    status VARCHAR(50) DEFAULT 'todo',
    priority INTEGER DEFAULT 1,
    estimated_effort INTEGER DEFAULT 0,
    actual_effort INTEGER DEFAULT 0,
    is_blocked BOOLEAN DEFAULT FALSE,
    tags TEXT,
    created_by INTEGER REFERENCES users(user_id)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO users (username, email, profile_bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO users (username, email, profile_bio) VALUES ('regular_user', 'user@example.com', 'Standard User');

INSERT INTO departments (dept_name, dept_code, manager_id) VALUES ('Engineering', 'ENG-001', 1);
INSERT INTO departments (dept_name, dept_code, manager_id) VALUES ('Marketing', 'MKT-001', 2);

INSERT INTO projects (project_name, dept_id, start_date, status) VALUES ('Database Migration', 1, '2023-01-01', 'in-progress');
INSERT INTO projects (project_name, dept_id, start_date, status) VALUES ('New Website', 2, '2023-02-01', 'planned');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Contributor');

INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (1, 1, 'Define Schema', 'completed');
INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'Write Migrations', 'in-progress');
INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (2, 2, 'Draft Content', 'todo');

ALTER TABLE users ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE users ADD COLUMN failure_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE users ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE users ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN avatar_url TEXT;

ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(30);
ALTER TABLE departments ADD COLUMN office_room VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN work_hours_start TIME;
ALTER TABLE departments ADD COLUMN work_hours_end TIME;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(100);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN jira_link TEXT;
ALTER TABLE projects ADD COLUMN confluence_link TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_budget_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES users(user_id);

ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hourly_rate INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN access_key VARCHAR(100);
ALTER TABLE project_members ADD COLUMN office_seat VARCHAR(20);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN equipment_assigned TEXT;
ALTER TABLE project_members ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN last_comment_date TIMESTAMP;