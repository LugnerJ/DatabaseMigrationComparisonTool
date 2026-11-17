DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10),
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    client_name VARCHAR(255),
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    priority INTEGER,
    internal_notes TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    milestone_date DATE
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    complexity_score INTEGER,
    is_billable BOOLEAN DEFAULT TRUE,
    tags VARCHAR(500),
    attachment_path VARCHAR(500),
    revision_count INTEGER DEFAULT 0
);
CREATE TABLE task_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_date TIMESTAMP,
    role_name VARCHAR(100),
    performance_rating INTEGER,
    comment TEXT,
    is_primary BOOLEAN,
    approved_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date TIMESTAMP,
    access_level VARCHAR(50),
    is_active BOOLEAN,
    added_by INTEGER REFERENCES users(user_id),
    notes TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON users TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT, UPDATE ON tasks TO junior_developer;
INSERT INTO users (user_id, username, email, created_at) VALUES (1, 'admin_user', 'admin@corp.com', CURRENT_TIMESTAMP);
INSERT INTO projects (project_id, project_name, budget) VALUES (101, 'Alpha Migration', 50000.00);
INSERT INTO tasks (task_id, project_id, task_title) VALUES (1001, 101, 'Schema Creation');
INSERT INTO task_assignments (assignment_id, task_id, user_id) VALUES (5001, 1001, 1);
INSERT INTO project_members (membership_id, project_id, user_id) VALUES (9001, 101, 1);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN nickname VARCHAR(100);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(100);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE users ADD COLUMN employment_date DATE;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN manager_user_id INTEGER;
ALTER TABLE users ADD COLUMN vacation_days INTEGER;
ALTER TABLE users ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN actual_cost NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE tasks ADD COLUMN source_branch VARCHAR(100);
ALTER TABLE tasks ADD COLUMN target_branch VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_automated BOOLEAN;
ALTER TABLE tasks ADD COLUMN testing_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE task_assignments ADD COLUMN workload_hours INTEGER;
ALTER TABLE task_assignments ADD COLUMN start_date DATE;
ALTER TABLE task_assignments ADD COLUMN end_date DATE;
ALTER TABLE task_assignments ADD COLUMN status VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN review_needed BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN role_description TEXT;
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE project_members ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_external BOOLEAN;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN location_site VARCHAR(100);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_members ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50)