DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_executor;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    department_id INTEGER REFERENCES departments(id),
    role_name VARCHAR(50),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours NUMERIC(10, 2),
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    description TEXT
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_executor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO task_executor;
GRANT SELECT, INSERT, UPDATE ON task_comments TO task_executor;
GRANT SELECT ON projects TO task_executor;
GRANT SELECT ON users TO task_executor;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE team_members ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE users ADD COLUMN biography TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE team_members ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN reminder_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE team_members ADD COLUMN vacation_days_remaining INTEGER DEFAULT 20;
ALTER TABLE project_assignments ADD COLUMN internal_reference_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_code VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE team_members ADD COLUMN skills TEXT[];
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE team_members ADD COLUMN office_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE team_members ADD COLUMN performance_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN exit_reason TEXT;
ALTER TABLE tasks ADD COLUMN client_facing_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE team_members ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE tasks ADD COLUMN archival_date DATE;
ALTER TABLE task_comments ADD COLUMN access_log_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN cost_allocation_key VARCHAR(50);
ALTER TABLE team_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_update_frequency VARCHAR(20);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN formatting_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE departments ADD COLUMN legal_entity_name VARCHAR(255);
ALTER TABLE team_members ADD COLUMN emergency_contact_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_lead_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimate_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE users ADD COLUMN tax_id_masked VARCHAR(20);
ALTER TABLE departments ADD COLUMN capacity_percentage INTEGER DEFAULT 100;
ALTER TABLE team_members ADD COLUMN access_card_serial VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(20);
ALTER TABLE team_members ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN allocation_priority INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN location_id INTEGER;
ALTER TABLE users ADD COLUMN clearance_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE team_members ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN cost_impact_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN hierarchy_level INTEGER DEFAULT 1;
ALTER TABLE team_members ADD COLUMN uniform_size VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN skill_utilization_score INTEGER;
ALTER TABLE tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE task_comments ADD COLUMN comment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN last_reviewed_by_id INTEGER;
ALTER TABLE users ADD COLUMN account_expiry_date DATE;
ALTER TABLE departments ADD COLUMN primary_function VARCHAR(100);
ALTER TABLE team_members ADD COLUMN vehicle_registration VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN task_load_balance_score NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN color_code VARCHAR(7);
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN access_restricted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE team_members ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN completion_bonus_applied BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN recurring_pattern VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sequence_number INTEGER;