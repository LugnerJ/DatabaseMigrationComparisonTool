DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS read_only_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    head_of_department VARCHAR(255),
    notes TEXT
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INT REFERENCES departments(id),
    role VARCHAR(50) DEFAULT 'employee',
    joined_date DATE DEFAULT CURRENT_DATE,
    is_enabled BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    profile_bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INT REFERENCES users(id),
    budget_allocated NUMERIC(15, 2),
    client_name VARCHAR(255),
    tags TEXT[],
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'open',
    estimated_hours INT,
    actual_hours INT DEFAULT 0,
    severity_level VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES users(id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(512)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE,
    hours_allocated_weekly INT
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;

GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON users TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON tasks TO read_only_user;
GRANT SELECT ON task_comments TO read_only_user;
GRANT SELECT ON project_assignments TO read_only_user;

ALTER TABLE users ADD COLUMN social_security_hash TEXT;
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE users ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN email_notifications BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN sms_notifications BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN configuration_data TEXT;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN completion_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(512);
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE tasks ADD COLUMN dependency_notes TEXT;
ALTER TABLE tasks ADD COLUMN subtask_count INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INT;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN skill_set_required TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;