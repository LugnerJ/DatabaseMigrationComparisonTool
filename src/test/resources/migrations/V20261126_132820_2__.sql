DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS app_read_only;
DROP ROLE IF EXISTS migration_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(150),
    dept_id INT REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INT REFERENCES users_profiles(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users_profiles(user_id),
    summary TEXT NOT NULL,
    priority INT DEFAULT 1,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    change_type VARCHAR(50),
    old_value TEXT,
    new_value TEXT,
    changed_by INT REFERENCES users_profiles(user_id),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users_profiles(user_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_profiles(user_id),
    role_name VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_user_role;
CREATE ROLE app_read_only;
CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_role;

INSERT INTO departments (dept_name) VALUES ('Engineering'), ('HR'), ('Finance'), ('Marketing'), ('Sales'), ('Operations'), ('Legal'), ('Product');

INSERT INTO users_profiles (username, email, full_name, dept_id) VALUES 
('alice', 'alice@company.com', 'Alice Smith', 1),
('bob', 'bob@company.com', 'Bob Jones', 2),
('charlie', 'charlie@company.com', 'Charlie Brown', 3),
('dave', 'dave@company.com', 'Dave Wilson', 1),
('eve', 'eve@company.com', 'Eve Davis', 4);

INSERT INTO projects (title, description, budget, manager_id) VALUES 
('Infrastructure Upgrade', 'Migrating servers to cloud', 50000.00, 1),
('New HR Portal', 'Digital transformation of HR', 25000.00, 2),
('Q3 Financial Audit', 'Review of yearly finances', 10000.00, 3);

INSERT INTO tasks (project_id, assigned_to, summary, priority) VALUES 
(1, 4, 'Setup database cluster', 5),
(1, 4, 'Configure load balancer', 4),
(2, 5, 'Develop login page', 3),
(3, 3, 'Collect invoices', 2);

INSERT INTO task_comments (task_id, user_id, content) VALUES 
(1, 1, 'Starting the infrastructure migration.'),
(1, 4, 'Database cluster is ready.'),
(2, 5, 'Login page is in review.');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES 
(1, 1, 'Lead'),
(1, 4, 'Developer'),
(2, 2, 'Project Owner'),
(3, 3, 'Auditor');

CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_users_dept ON users_profiles(dept_id);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);

ALTER TABLE users_profiles ADD COLUMN internal_id VARCHAR(20) DEFAULT 'N/A';
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10) DEFAULT 'Low';
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10) DEFAULT 'OPEN';
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(10) DEFAULT '0000';
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE task_history ADD COLUMN summary_short VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_id INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE departments ADD COLUMN location VARCHAR(100) DEFAULT 'Remote';
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE users_profiles ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE tasks ADD COLUMN labels TEXT;
ALTER TABLE task_history ADD COLUMN session_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN availability_percent INT DEFAULT 100;
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(150);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN effort_estimate_hours INT DEFAULT 0;
ALTER TABLE task_history ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE users_profiles ADD COLUMN language_pref VARCHAR(10) DEFAULT 'EN';
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20) DEFAULT 'PUBLIC';
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_history ADD COLUMN user_agent TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'PRIVATE';
ALTER TABLE project_assignments ADD COLUMN skills_required TEXT;
ALTER TABLE users_profiles ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_score INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_history ADD COLUMN timestamp_utc TIMESTAMP;
ALTER TABLE departments ADD COLUMN is_remote_only BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2) DEFAULT 0.00;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE tasks ADD COLUMN flag_color VARCHAR(20);
ALTER TABLE task_history ADD COLUMN operation_success BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INT;
ALTER TABLE users_profiles ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN annual_review_date DATE;
ALTER TABLE tasks ADD COLUMN completion_percentage INT DEFAULT 0;
ALTER TABLE task_history ADD COLUMN application_version VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count_limit INT;
ALTER TABLE task_comments ADD COLUMN anonymous_post BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN security_clearance_level INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN secondary_manager_id INT;
ALTER TABLE tasks ADD COLUMN recurring_pattern VARCHAR(50);
ALTER TABLE task_history ADD COLUMN database_node_id INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN project_capacity INT DEFAULT 10;
ALTER TABLE task_comments ADD COLUMN ip_v6_address VARCHAR(128);
ALTER TABLE project_assignments ADD COLUMN allocation_priority INT DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(12, 2) DEFAULT 0.00;
ALTER TABLE task_history ADD COLUMN request_id UUID DEFAULT gen_random_uuid();
ALTER TABLE departments ADD COLUMN is_profitable BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN likes_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(30);
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE task_history ADD COLUMN error_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN legacy_system_id INT;
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN contractor_id INT;
ALTER TABLE users_profiles ADD COLUMN onboarding_date DATE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocking_task_id INT;
ALTER TABLE task_history ADD COLUMN recovery_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN accounting_unit VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN start_date_override DATE;
ALTER TABLE users_profiles ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN security_category VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20) DEFAULT 'PENDING';
ALTER TABLE task_history ADD COLUMN audit_trail_id BIGINT;
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE project_assignments ADD COLUMN end_date_override DATE;
ALTER TABLE users_profiles ADD COLUMN user_role_level INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_weight INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN task_template_id INT;
ALTER TABLE task_history ADD COLUMN retry_count INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN cluster_id INT;
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE project_assignments ADD COLUMN work_shift_type VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN auto_close_days INT DEFAULT 30;
ALTER TABLE task_history ADD COLUMN schema_version VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_node_id INT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN vacation_approval_id INT;
ALTER TABLE users_profiles ADD COLUMN department_access_mask INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_group_id INT;
ALTER TABLE tasks ADD COLUMN task_color_hex VARCHAR(7);
ALTER TABLE task_history ADD COLUMN client_host_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN comment_template_id INT;
ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN closure_reason VARCHAR(100);
ALTER TABLE tasks ADD COLUMN last_verified_by INT;
ALTER TABLE task_history ADD COLUMN row_data_hash VARCHAR(64)