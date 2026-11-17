DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member'
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    address VARCHAR(500),
    avatar_url VARCHAR(1024),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planning',
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users (username, email, role) VALUES ('admin', 'admin@system.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('manager', 'manager@system.com', 'manager');
INSERT INTO projects (owner_id, name, description, status) VALUES (1, 'Alpha Project', 'Database Migration', 'active');
INSERT INTO tasks (project_id, title, details, priority) VALUES (1, 'Setup Schema', 'Define tables', 5);
INSERT INTO tasks (project_id, title, details, priority) VALUES (1, 'Configure Users', 'Grant permissions', 4);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial migration step.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Confirmed schema.');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 2, 'Lead');
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN password_salt VARCHAR(255);
ALTER TABLE users ADD COLUMN failed_login_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN session_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN meta_data TEXT;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(1024);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE project_assignments ADD COLUMN permissions_mask INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_start_date DATE;
ALTER TABLE project_assignments ADD COLUMN access_end_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN department_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_work_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_status VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN certification_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN audit_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN last_modified_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN internal_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN approval_state VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN sync_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN platform_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN node_identifier VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN shard_key VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN region_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN zone_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN service_level_agreement VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN vendor_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_sponsor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN board_member_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN executive_sponsor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN stakeholder_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN stability_index NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN performance_metric NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN capacity_utilization NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN utilization_goal NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN backlog_size INTEGER;
ALTER TABLE project_assignments ADD COLUMN velocity_score NUMERIC(5, 2)