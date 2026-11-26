DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS project_reader;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    priority_level INTEGER DEFAULT 1,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    description TEXT
);
CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER REFERENCES project_categories(category_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours REAL,
    difficulty_score SMALLINT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_reader;
GRANT INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO users (username, email, dept_id) VALUES ('admin_user', 'admin@corp.com', 1);
INSERT INTO users (username, email, dept_id) VALUES ('dev_user', 'dev@corp.com', 1);
INSERT INTO projects (title, owner_id, priority_level) VALUES ('Database Migration', 1, 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_score) VALUES (1, 'Schema Creation', 'completed', 2);
INSERT INTO project_tasks (project_id, title, status, difficulty_score) VALUES (1, 'User Provisioning', 'in_progress', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_score) VALUES (1, 'Permission Setup', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, difficulty_score) VALUES (1, 'Documentation', 'pending', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial schema tables created successfully.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Users migration scripts verified.');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN location_code VARCHAR(10);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE users ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_categories ADD COLUMN color_code VARCHAR(7);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN category_id INTEGER REFERENCES project_categories(category_id);
ALTER TABLE project_tasks ADD COLUMN recurrence_interval VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE users ADD COLUMN job_title VARCHAR(150);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN complexity_factor REAL;
ALTER TABLE project_categories ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN status VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN notify_on_update BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_categories ADD COLUMN icon_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(64);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_categories ADD COLUMN sort_order INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN stakeholders TEXT[];
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(1024);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN address_line_1 VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_categories ADD COLUMN is_system_defined BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN address_line_2 VARCHAR(255);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN total_budget_allocated NUMERIC(18, 2);
ALTER TABLE project_tasks ADD COLUMN resolution_time_minutes INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_history_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE projects ADD COLUMN kpi_target_value REAL;
ALTER TABLE project_tasks ADD COLUMN dependencies INTEGER[];
ALTER TABLE project_categories ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE departments ADD COLUMN state_province VARCHAR(100);
ALTER TABLE users ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN board_column_id INTEGER;
ALTER TABLE task_comments ADD COLUMN mentioned_users INTEGER[];
ALTER TABLE project_assignments ADD COLUMN temporary_access_expiry TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_type VARCHAR(20);
ALTER TABLE project_categories ADD COLUMN tag_list TEXT[];
ALTER TABLE departments ADD COLUMN country VARCHAR(100);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER REFERENCES users(user_id);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE users ADD COLUMN status_message VARCHAR(255);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tag_ids INTEGER[];
ALTER TABLE project_categories ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE departments ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(1024);
ALTER TABLE project_tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN flags INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN assigned_by INTEGER REFERENCES users(user_id);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(255);
ALTER TABLE users ADD COLUMN local_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_points INTEGER;
ALTER TABLE project_categories ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_status_update TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN archive_reason TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score REAL;
ALTER TABLE project_assignments ADD COLUMN is_remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE project_categories ADD COLUMN icon_color VARCHAR(7);
ALTER TABLE departments ADD COLUMN facility_type VARCHAR(50);
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN team_capacity_factor REAL;
ALTER TABLE project_tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE users ADD COLUMN notification_preferences TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_tested_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_categories ADD COLUMN access_roles TEXT[];