DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    head_user_id INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES system_users(user_id),
    join_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget NUMERIC(15, 2)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150),
    due_date DATE,
    completion_percentage INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    commenter_id INTEGER REFERENCES system_users(user_id),
    comment_body TEXT,
    written_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO departments (dept_name, head_user_id) VALUES ('Engineering', 1);
INSERT INTO projects (project_name, status, budget) VALUES ('Migration Project', 'IN_PROGRESS', 500000.00);
INSERT INTO project_milestones (project_id, title, due_date, completion_percentage) VALUES (1, 'Phase 1', '2025-01-01', 20);
INSERT INTO project_tasks (milestone_id, task_description, priority, assigned_to) VALUES (1, 'Setup Schema', 1, 1);
INSERT INTO task_comments (task_id, commenter_id, comment_body) VALUES (1, 1, 'Initial migration setup started.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO department_members (dept_id, user_id) VALUES (1, 1);
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER;
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE system_users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN created_by INTEGER REFERENCES system_users(user_id);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE project_milestones ADD COLUMN is_achieved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN closed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN revoked_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'PUBLIC';
ALTER TABLE user_profiles ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE project_milestones ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN account_expiry_date DATE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 2);
ALTER TABLE user_profiles ADD COLUMN gender VARCHAR(20);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_milestones ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN memo TEXT;
ALTER TABLE system_users ADD COLUMN failed_login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN visibility_scope VARCHAR(20) DEFAULT 'INTERNAL';
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN linkedin_url TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN manager_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN delegation_id INTEGER;
ALTER TABLE system_users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN website_url TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE system_users ADD COLUMN auth_method VARCHAR(20) DEFAULT 'PASSWORD';
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN author_ip VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE system_users ADD COLUMN preferred_theme VARCHAR(20);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE user_profiles ADD COLUMN skype_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE system_users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reference_link TEXT;
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE project_milestones ADD COLUMN sequence_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE system_users ADD COLUMN sso_identifier VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE task_comments ADD COLUMN encryption_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_milestones ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE system_users ADD COLUMN registration_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN read_by_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN capacity_utilization INTEGER;
ALTER TABLE system_users ADD COLUMN profile_picture_path TEXT;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(project_id);
ALTER TABLE task_comments ADD COLUMN original_comment_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_plan_url TEXT;
ALTER TABLE project_milestones ADD COLUMN progress_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_units VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);