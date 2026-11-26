DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    region_id INTEGER,
    description TEXT
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) DEFAULT 'iAmAHighlySecure!Password!1',
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    budget NUMERIC(15, 2),
    total_hours_estimated INTEGER,
    category VARCHAR(100)
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    name VARCHAR(255) NOT NULL,
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    notes TEXT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_user_id INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    task_priority VARCHAR(20),
    task_status VARCHAR(20),
    description TEXT,
    difficulty_level INTEGER
);
CREATE TABLE project_memberships (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO departments (name, code, budget_limit) VALUES ('Engineering', 'ENG', 5000000.00);
INSERT INTO departments (name, code, budget_limit) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget_limit) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO users (username, email, department_id) VALUES ('admin_sys', 'admin@corp.com', 1);
INSERT INTO projects (title, owner_id, status, budget) VALUES ('Cloud Migration', 1, 'In Progress', 150000.00);
INSERT INTO projects (title, owner_id, status, budget) VALUES ('Internal Portal', 1, 'Planning', 50000.00);
INSERT INTO project_milestones (project_id, name, target_date) VALUES (1, 'Phase 1 Alpha', '2024-12-01');
INSERT INTO project_tasks (project_id, title, assigned_user_id, task_priority) VALUES (1, 'Database Schema Setup', 1, 'High');
INSERT INTO project_tasks (project_id, title, assigned_user_id, task_priority) VALUES (2, 'Design UI', 1, 'Medium');
INSERT INTO project_memberships (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN tag_list TEXT;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE project_milestones ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE users ADD COLUMN slack_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN actual_completion_date TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_memberships ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_memberships ADD COLUMN weekly_hours_allocation INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN mandatory_training_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN account_expiry_date DATE;
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN feedback_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_tasks ADD COLUMN notify_on_change BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN milestone_color_code VARCHAR(10);
ALTER TABLE project_memberships ADD COLUMN notification_preferences TEXT;
ALTER TABLE project_memberships ADD COLUMN vacation_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operational_cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN business_unit_code VARCHAR(50);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_identifier VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN internal_task_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN auto_close_after_days INTEGER;
ALTER TABLE project_milestones ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE project_memberships ADD COLUMN emergency_contact_user_id INTEGER;
ALTER TABLE project_memberships ADD COLUMN project_access_token VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department_user_id INTEGER;
ALTER TABLE departments ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE users ADD COLUMN bio_text TEXT;
ALTER TABLE users ADD COLUMN public_profile_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_vision_statement TEXT;
ALTER TABLE projects ADD COLUMN resource_management_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE project_tasks ADD COLUMN error_handling_config TEXT;
ALTER TABLE project_milestones ADD COLUMN dependency_graph_data TEXT;
ALTER TABLE project_milestones ADD COLUMN retrospective_notes TEXT;
ALTER TABLE project_memberships ADD COLUMN internal_commentary TEXT;
ALTER TABLE project_memberships ADD COLUMN project_security_group_id INTEGER;
ALTER TABLE departments ADD COLUMN department_website_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN social_media_page_url VARCHAR(500);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN recovery_phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market_segment VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_impact_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE project_milestones ADD COLUMN phase_owner_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN regulatory_review_date DATE;
ALTER TABLE project_memberships ADD COLUMN audit_log_summary TEXT;
ALTER TABLE project_memberships ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN diversity_score NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN corporate_alignment_index INTEGER;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE users ADD COLUMN employee_id_string VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN secondary_technology_stack VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN git_branch_name VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN client_signoff_id VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN milestone_type_category VARCHAR(50)