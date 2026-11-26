DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(50),
    rank_level INTEGER,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER,
    priority_level INTEGER,
    status_code VARCHAR(10)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    joined_date DATE,
    role_name VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    member_id INTEGER REFERENCES project_members(member_id),
    allocated_percentage INTEGER,
    notes TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
INSERT INTO users (user_id, username, email, created_at, is_active, department, rank_level, last_login) VALUES (1, 'admin_user', 'admin@corp.com', CURRENT_TIMESTAMP, TRUE, 'Admin', 10, CURRENT_TIMESTAMP);
INSERT INTO users (user_id, username, email, created_at, is_active, department, rank_level, last_login) VALUES (2, 'dev_lead', 'dev@corp.com', CURRENT_TIMESTAMP, TRUE, 'Engineering', 8, CURRENT_TIMESTAMP);
INSERT INTO projects (project_id, project_name, budget, start_date, end_date, manager_id, priority_level, status_code) VALUES (101, 'Alpha Migration', 50000.00, '2023-01-01', '2023-12-31', 1, 1, 'ACTIVE');
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date, status, estimated_hours, actual_hours) VALUES (5001, 101, 'Setup DB', 'Initialize schema', 2, '2023-02-01', 'COMPLETED', 20, 15);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (9001, 5001, 2, 'Database migration structure defined', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (9002, 5001, 1, 'Looks good, proceeding to next phase', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (9003, 5001, 2, 'Verified constraints and indexes', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (9004, 5001, 1, 'Deployment scheduled for weekend', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (9005, 5001, 2, 'Log files archived', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (9006, 5001, 1, 'Backup verified successfully', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (9007, 5001, 2, 'Ready for production move', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (9008, 5001, 1, 'Approved, execute now', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (9009, 5001, 2, 'Execution successful', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (9010, 5001, 1, 'Closing task ticket', CURRENT_TIMESTAMP);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE task_comments ADD COLUMN severity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN workload_factor NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN start_assignment DATE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN email_notifications BOOLEAN;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_assignment DATE;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE users ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_hidden BOOLEAN;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE users ADD COLUMN account_expiry_date DATE;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN quality_score NUMERIC(4,2);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN scheduling_priority INTEGER;
ALTER TABLE users ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_date DATE;
ALTER TABLE task_comments ADD COLUMN emoji_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN task_approval_required BOOLEAN;
ALTER TABLE users ADD COLUMN home_office_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sender_ip VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN sub_project_id INTEGER;
ALTER TABLE users ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN bug_severity VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(4,2);
ALTER TABLE users ADD COLUMN github_username VARCHAR(255);
ALTER TABLE projects ADD COLUMN tenant_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN component_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN signature_text TEXT;
ALTER TABLE project_assignments ADD COLUMN shift_id INTEGER;
ALTER TABLE users ADD COLUMN manager_approval_required BOOLEAN;
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN primary_responsibility BOOLEAN;
ALTER TABLE users ADD COLUMN bio_length_limit INTEGER;
ALTER TABLE projects ADD COLUMN archiving_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE task_comments ADD COLUMN flag_reason VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN training_status VARCHAR(50);
ALTER TABLE users ADD COLUMN auth_method VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_guid VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN log_entry_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15,2);
ALTER TABLE task_comments ADD COLUMN metadata_json TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_allocation_code VARCHAR(50);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN encryption_version VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE users ADD COLUMN user_domain VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN target_release_version VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN audit_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN data_access_level INTEGER;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN report_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_locked BOOLEAN;
ALTER TABLE users ADD COLUMN onboarding_completed BOOLEAN;
ALTER TABLE projects ADD COLUMN status_history_log TEXT;
ALTER TABLE project_tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE task_comments ADD COLUMN deleted_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN final_evaluation_grade VARCHAR(5)