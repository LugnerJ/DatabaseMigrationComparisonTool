DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS data_analyst;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_data TEXT,
    department_id INT
);
CREATE TABLE department_staff (
    id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(id),
    department_id INT NOT NULL REFERENCES departments(id),
    joined_date DATE DEFAULT CURRENT_DATE,
    role_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'draft'
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(id),
    assigned_to INT REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT NOT NULL REFERENCES project_tasks(id),
    author_id INT NOT NULL REFERENCES users(id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(id),
    user_id INT NOT NULL REFERENCES users(id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INT DEFAULT 0
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 'NYC');
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 250000.00, 'LAX');
INSERT INTO users (username, email, is_active, department_id) VALUES ('admin_user', 'admin@corp.com', TRUE, 1);
INSERT INTO users (username, email, is_active, department_id) VALUES ('dev_one', 'dev1@corp.com', TRUE, 1);
INSERT INTO projects (title, description, manager_id, status) VALUES ('Migration Alpha', 'Database Refactoring', 1, 'active');
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Setup Indexes', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Update Permissions', 3);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Refactor Tables', 4);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Indexes are created.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Permissions applied to service_app.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'Migration script executed successfully.');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_level INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_weight INT DEFAULT 0;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE projects ADD COLUMN category_id INT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department_id INT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INT;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE project_tasks ADD COLUMN labels TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN modified_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN reference_link TEXT;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE project_assignments ADD COLUMN start_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN capacity_index INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN public_viewable BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN security_level INT DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN parent_project_id INT;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN remote_access BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN address_line_one TEXT;
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(7);
ALTER TABLE task_comments ADD COLUMN user_agent TEXT;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN weekly_capacity INT;
ALTER TABLE departments ADD COLUMN address_line_two TEXT;
ALTER TABLE project_tasks ADD COLUMN recurring_pattern TEXT;
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE projects ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE users ADD COLUMN security_question_one TEXT;
ALTER TABLE project_assignments ADD COLUMN primary_contact BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN external_link TEXT;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN security_question_two TEXT;
ALTER TABLE project_assignments ADD COLUMN secondary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN country_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN last_review_date DATE;
ALTER TABLE task_comments ADD COLUMN system_log_id INT;
ALTER TABLE projects ADD COLUMN custom_metadata_fields TEXT;
ALTER TABLE users ADD COLUMN account_expiry_date DATE;
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INT;
ALTER TABLE departments ADD COLUMN city VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN auto_close_on_complete BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN emoji_set TEXT;
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN contract_id INT;
ALTER TABLE departments ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN notification_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN formatting_style VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE users ADD COLUMN status_update_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN state_province VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN work_log_json TEXT;
ALTER TABLE task_comments ADD COLUMN read_by_ids TEXT;
ALTER TABLE projects ADD COLUMN kpi_threshold NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN department_access_level INT;
ALTER TABLE project_assignments ADD COLUMN commission_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN next_due_reminder DATE;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE projects ADD COLUMN risk_rating INT;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap_policy VARCHAR(50);
ALTER TABLE departments ADD COLUMN website_url TEXT;
ALTER TABLE project_tasks ADD COLUMN sequence_order INT;
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN internal_project_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN phone_contact VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN status_update_log TEXT;
ALTER TABLE task_comments ADD COLUMN archived_comment BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE users ADD COLUMN challenge_response_hash TEXT;
ALTER TABLE project_assignments ADD COLUMN training_requirements TEXT;
ALTER TABLE departments ADD COLUMN office_building_id INT;
ALTER TABLE project_tasks ADD COLUMN milestone_id INT;
ALTER TABLE task_comments ADD COLUMN attachment_metadata TEXT;