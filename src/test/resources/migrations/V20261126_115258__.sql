DROP TABLE IF EXISTS project_attachments;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS john_doe_user;
DROP USER IF EXISTS jane_smith_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    status VARCHAR(50) DEFAULT 'active',
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    project_manager_id INT REFERENCES users_profiles(user_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    due_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    assigned_to INT REFERENCES users_profiles(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users_profiles(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    file_path TEXT NOT NULL,
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_attachments (
    attachment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    file_path TEXT NOT NULL
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_profiles(user_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_role;
CREATE ROLE developer_role;

CREATE USER john_doe_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER jane_smith_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks, task_comments TO developer_role;

GRANT analyst_role TO john_doe_user;
GRANT developer_role TO jane_smith_user;

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Data Science', 'DS');

INSERT INTO users_profiles (username, email, dept_id, is_admin) VALUES ('john_doe', 'john@company.com', 1, FALSE);
INSERT INTO users_profiles (username, email, dept_id, is_admin) VALUES ('jane_smith', 'jane@company.com', 2, TRUE);

INSERT INTO projects (project_name, budget, project_manager_id) VALUES ('Database Migration', 50000.00, 2);
INSERT INTO projects (project_name, budget, project_manager_id) VALUES ('Cloud Infrastructure', 75000.00, 2);

ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE users_profiles ADD COLUMN employee_id INT;
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE task_attachments ADD COLUMN file_size_kb INT;
ALTER TABLE projects ADD COLUMN customer_id INT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INT DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN hire_date DATE;
ALTER TABLE departments ADD COLUMN site_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN parent_project_id INT;
ALTER TABLE users_profiles ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(10);
ALTER TABLE project_attachments ADD COLUMN uploader_id INT;
ALTER TABLE project_tasks ADD COLUMN effort_complexity VARCHAR(20);
ALTER TABLE projects ADD COLUMN accounting_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE project_assignments ADD COLUMN project_role_type VARCHAR(30);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE task_attachments ADD COLUMN file_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN risk_level INT;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_attachments ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE users_profiles ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE project_milestones ADD COLUMN completion_notes TEXT;
ALTER TABLE task_attachments ADD COLUMN is_encrypted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INT;
ALTER TABLE project_attachments ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN work_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN foundation_year INT;
ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN deliverable_type VARCHAR(50);
ALTER TABLE task_attachments ADD COLUMN storage_bucket VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN sentiment_score INT;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN resource_allocated_id INT;
ALTER TABLE task_attachments ADD COLUMN checksum VARCHAR(64);
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_attachments ADD COLUMN access_rights VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN fiscal_year_end VARCHAR(5);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_id INT;
ALTER TABLE project_milestones ADD COLUMN approval_date DATE;
ALTER TABLE task_attachments ADD COLUMN uploaded_by_device VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN mention_list VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN milestone_weight NUMERIC(5,2);
ALTER TABLE task_attachments ADD COLUMN expiration_date DATE;
ALTER TABLE task_comments ADD COLUMN attachment_reference_id INT;
ALTER TABLE project_attachments ADD COLUMN retention_policy VARCHAR(50) DEFAULT 'standard';
ALTER TABLE users_profiles ADD COLUMN access_token VARCHAR(255);
ALTER TABLE departments ADD COLUMN capacity_limit INT;
ALTER TABLE projects ADD COLUMN project_short_description VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_milestones ADD COLUMN is_milestone_met BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN original_file_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN platform_source VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN portfolio_id INT;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INT;
ALTER TABLE project_milestones ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE task_attachments ADD COLUMN bandwidth_usage NUMERIC(10,2);
ALTER TABLE task_comments ADD COLUMN pinned_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_attachments ADD COLUMN tags VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN account_expiry_date DATE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN approval_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT;
ALTER TABLE project_milestones ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE task_attachments ADD COLUMN security_level INT DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN content_hash VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INT;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_milestones ADD COLUMN budget_allocation NUMERIC(15,2);
ALTER TABLE task_attachments ADD COLUMN thumbnail_path VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(5);
ALTER TABLE project_attachments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN avatar_url VARCHAR(512);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_type VARCHAR(20) DEFAULT 'story_points';
ALTER TABLE project_milestones ADD COLUMN meeting_id INT;
ALTER TABLE task_attachments ADD COLUMN compression_ratio NUMERIC(5,2);
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN contract_end_date DATE;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE project_tasks ADD COLUMN last_synced_at TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN visibility_setting VARCHAR(20) DEFAULT 'private'