DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_bio TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(100) DEFAULT 'UTC',
    account_status VARCHAR(50) DEFAULT 'verified',
    login_attempts INT DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    visibility_level VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_teams (
    team_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    team_name VARCHAR(255) NOT NULL,
    department VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    team_id INT NOT NULL,
    user_id INT NOT NULL,
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_level INT DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    assigned_to INT,
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    status VARCHAR(50),
    priority INT,
    estimated_hours INT,
    actual_hours INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DROP ROLE IF EXISTS app_manager;
CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_teams TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_manager;
ALTER TABLE users ADD COLUMN department_code VARCHAR(10);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN security_clearance_level INT;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN bio_summary VARCHAR(500);
ALTER TABLE users ADD COLUMN linked_profile_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN managed_by_id INT;
ALTER TABLE project_tasks ADD COLUMN subtask_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocker_id INT;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN hardware_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN software_dependencies VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN comment_thread_id INT;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_teams ADD COLUMN lead_user_id INT;
ALTER TABLE project_teams ADD COLUMN team_capacity INT;
ALTER TABLE project_teams ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_teams ADD COLUMN meeting_room_default VARCHAR(50);
ALTER TABLE project_teams ADD COLUMN sprint_velocity_avg INT;
ALTER TABLE project_teams ADD COLUMN remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_teams ADD COLUMN project_type_specialization VARCHAR(100);
ALTER TABLE project_teams ADD COLUMN team_description VARCHAR(1000);
INSERT INTO users (username, email, department_code, office_location) VALUES ('admin', 'admin@system.com', 'IT', 'HQ');
INSERT INTO projects (owner_id, project_name, status, budget) VALUES (1, 'Legacy System Migration', 'In Progress', 50000.00);
INSERT INTO project_teams (project_id, team_name, department) VALUES (1, 'Data Engineering', 'IT');
INSERT INTO project_members (team_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_tasks (project_id, task_name, status, priority) VALUES (1, 'Setup Database', 'Completed', 1);