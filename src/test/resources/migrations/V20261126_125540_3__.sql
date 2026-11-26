DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10),
    employee_level INT DEFAULT 1,
    contact_phone VARCHAR(20),
    office_location VARCHAR(100),
    last_login TIMESTAMP,
    user_metadata VARCHAR(500)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INT,
    status_flag VARCHAR(50),
    client_name VARCHAR(200),
    contract_ref VARCHAR(50),
    internal_code VARCHAR(20),
    manager_id INT REFERENCES users(user_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_date DATE,
    allocation_percentage INT,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    status VARCHAR(50),
    priority VARCHAR(20),
    milestone_tag VARCHAR(50),
    created_by INT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    attachment_path VARCHAR(255),
    version_number INT,
    edited_at TIMESTAMP,
    edit_reason VARCHAR(255),
    sentiment_score INT,
    tags VARCHAR(255)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    task_id INT REFERENCES tasks(task_id),
    assigned_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP,
    reviewer_id INT REFERENCES users(user_id),
    approval_status VARCHAR(20),
    log_entry TEXT,
    time_spent_minutes INT,
    billable_hours INT,
    extra_data VARCHAR(1000)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT, UPDATE ON project_assignments TO developer_role;
ALTER TABLE users ADD COLUMN bio_text VARCHAR(2000);
ALTER TABLE projects ADD COLUMN color_theme VARCHAR(20);
ALTER TABLE tasks ADD COLUMN difficulty_index INT;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_count INT;
ALTER TABLE project_assignments ADD COLUMN priority_override INT;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN storage_bucket_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_members ADD COLUMN external_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN hidden_from_dashboard BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN certification_level INT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN session_id VARCHAR(100);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN governance_policy VARCHAR(200);
ALTER TABLE tasks ADD COLUMN dependency_ids VARCHAR(500);
ALTER TABLE project_members ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN device_info VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating INT;
ALTER TABLE tasks ADD COLUMN automation_script_ref VARCHAR(200);
ALTER TABLE project_members ADD COLUMN manager_approval_required BOOLEAN;
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE project_assignments ADD COLUMN auto_complete_enabled BOOLEAN;