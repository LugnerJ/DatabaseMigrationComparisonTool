DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10),
    description TEXT
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    address VARCHAR(500),
    status VARCHAR(20) DEFAULT 'active',
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority INT,
    created_by INT REFERENCES users(user_id),
    department_id INT REFERENCES departments(department_id),
    is_public BOOLEAN DEFAULT TRUE,
    tags TEXT,
    milestone_count INT DEFAULT 0
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    contribution_score INT DEFAULT 0,
    permissions_level VARCHAR(20),
    active_assignment BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    complexity INT,
    estimated_hours INT,
    actual_hours INT,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocker_reason TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    category VARCHAR(100),
    is_urgent BOOLEAN DEFAULT FALSE,
    reporter_id INT REFERENCES users(user_id)
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS audit_trail TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_id INT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS building_number INT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS profile_bio TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS language_pref VARCHAR(10);
ALTER TABLE users ADD COLUMN IF NOT EXISTS theme_mode VARCHAR(20);
ALTER TABLE users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS file_attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_score INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_level VARCHAR(20);