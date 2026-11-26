DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2)
);
CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    role_title VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role VARCHAR(50)
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT ON departments TO project_manager_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
INSERT INTO users (username, email, full_name) VALUES ('pm_admin', 'pm@company.com', 'Project Admin');
INSERT INTO users (username, email, full_name) VALUES ('dev_one', 'dev1@company.com', 'Developer One');
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Engineering', 'ENG-01', 500000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Operations', 'OPS-01', 250000.00);
INSERT INTO projects (project_name, start_date, end_date, status, priority) VALUES ('Core Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1);
INSERT INTO projects (project_name, start_date, end_date, status, priority) VALUES ('Security Audit', '2023-06-01', '2023-09-01', 'PLANNING', 2);
INSERT INTO tasks (project_id, assigned_to, task_description, deadline) VALUES (1, 2, 'Setup initial database schemas', '2023-02-01 17:00:00');
INSERT INTO tasks (project_id, assigned_to, task_description, deadline) VALUES (1, 2, 'Implement security policies', '2023-03-01 17:00:00');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Schema creation started successfully');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Encountered issue with primary keys');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE department_members ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE users ADD COLUMN city VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE task_comments ADD COLUMN resolution_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE users ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN effort_log TEXT;
ALTER TABLE task_comments ADD COLUMN read_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE users ADD COLUMN active_directory_dn TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN version_tag VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE users ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(50);
ALTER TABLE users ADD COLUMN job_title VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN original_comment_id INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN access_key VARCHAR(50);
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE projects ADD COLUMN security_zone VARCHAR(20);
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE users ADD COLUMN office_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN time_spent_minutes INTEGER;
ALTER TABLE task_comments ADD COLUMN flagged_as_spam BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE departments ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN social_security_last4 VARCHAR(4);
ALTER TABLE tasks ADD COLUMN external_link TEXT;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN governance_model VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE users ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(20);
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN source_repository TEXT;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE projects ADD COLUMN infrastructure_cost NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN vpn_subnet VARCHAR(20);
ALTER TABLE users ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN hardware_requirements TEXT;
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(20);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN release_version VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_window_start TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN floor_plan_url TEXT;
ALTER TABLE users ADD COLUMN status_notes TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN user_agent_info TEXT;
ALTER TABLE projects ADD COLUMN software_stack TEXT;
ALTER TABLE departments ADD COLUMN service_desk_email VARCHAR(100);
ALTER TABLE users ADD COLUMN bio_text TEXT;
ALTER TABLE tasks ADD COLUMN audit_trail_ref TEXT;
ALTER TABLE task_comments ADD COLUMN emoji_reaction_data TEXT;
ALTER TABLE projects ADD COLUMN legal_clearance_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN physical_access_level INTEGER;
ALTER TABLE users ADD COLUMN security_question_hash TEXT;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN migration_origin_id VARCHAR(50)