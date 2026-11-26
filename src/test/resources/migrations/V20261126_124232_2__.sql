DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES users(id),
    department_code VARCHAR(10),
    created_by VARCHAR(100),
    updated_at TIMESTAMP
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES users(id),
    priority_level VARCHAR(20),
    is_milestone BOOLEAN DEFAULT FALSE,
    notes TEXT
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    attachment_path VARCHAR(500)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_name VARCHAR(100),
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN home_address TEXT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN performance_score NUMERIC(3, 2);
ALTER TABLE users ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN location_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN labels TEXT;
ALTER TABLE tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN bug_severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE tasks ADD COLUMN verified_by INTEGER;
ALTER TABLE tasks ADD COLUMN time_logged_total INTEGER;
ALTER TABLE tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN device_info VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN read_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN priority_flag INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_set TEXT;
ALTER TABLE project_assignments ADD COLUMN daily_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN vacation_dates TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN remote_access BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN last_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN contract_signed_date DATE;
ALTER TABLE project_assignments ADD COLUMN compliance_status VARCHAR(50)