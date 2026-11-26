DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_read_user;
DROP USER IF EXISTS app_write_user;

CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    region VARCHAR(100),
    head_of_department VARCHAR(255)
);

CREATE TABLE users_app (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50) DEFAULT 'employee',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    profile_data TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    manager_id INTEGER REFERENCES users_app(id),
    budget_allocated NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_app(id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_user_id INTEGER REFERENCES users_app(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_write_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_write_user;

INSERT INTO departments (name, budget, region, head_of_department) 
VALUES ('Engineering', 500000.00, 'North America', 'Alice Johnson'),
       ('Marketing', 250000.00, 'Europe', 'Bob Smith'),
       ('Human Resources', 100000.00, 'Global', 'Charlie Davis');

INSERT INTO users_app (username, email, department_id, role, is_admin)
VALUES ('dev_user_1', 'dev1@corp.com', 1, 'lead', FALSE),
       ('mkt_user_1', 'mkt1@corp.com', 2, 'member', FALSE),
       ('hr_admin', 'hr@corp.com', 3, 'admin', TRUE);

INSERT INTO projects (name, description, manager_id, budget_allocated, status)
VALUES ('Project Alpha', 'Infrastructure migration', 1, 100000.00, 'active'),
       ('Project Beta', 'New marketing campaign', 2, 50000.00, 'planning');

INSERT INTO project_tasks (project_id, assigned_user_id, title, details, status)
VALUES (1, 1, 'Database setup', 'Install Postgres 16', 'in_progress'),
       (2, 2, 'Design mockups', 'Create UI wireframes', 'pending');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_members ADD COLUMN hours_contributed INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE users_app ADD COLUMN slack_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE users_app ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_days_used INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE users_app ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN appraisal_score NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE users_app ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN industry_tag VARCHAR(100);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE users_app ADD COLUMN signature_text TEXT;
ALTER TABLE projects ADD COLUMN audit_log_ref VARCHAR(100);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN linked_ticket_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE users_app ADD COLUMN security_question TEXT;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN project_clearance_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE departments ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE users_app ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE departments ADD COLUMN facility_id VARCHAR(50);
ALTER TABLE users_app ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN market_sector VARCHAR(100);
ALTER TABLE project_members ADD COLUMN team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_status VARCHAR(50);
ALTER TABLE users_app ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN goal_statement TEXT;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE users_app ADD COLUMN access_level_id INTEGER;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE project_members ADD COLUMN entry_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_list TEXT;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(255);
ALTER TABLE users_app ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN exit_interview_date DATE;
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE users_app ADD COLUMN training_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN onboarding_completed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN reporting_line_manager VARCHAR(255);
ALTER TABLE users_app ADD COLUMN certification_list TEXT;
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(4, 2);
ALTER TABLE project_members ADD COLUMN resource_allocation_pct INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE departments ADD COLUMN workspace_type VARCHAR(50);
ALTER TABLE users_app ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN impact_analysis TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users_app ADD COLUMN contract_end_date DATE;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE users_app ADD COLUMN display_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN access_token VARCHAR(255);
ALTER TABLE project_members ADD COLUMN team_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE departments ADD COLUMN climate_control_zone VARCHAR(50);
ALTER TABLE users_app ADD COLUMN biometric_id_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE project_members ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN execution_order INTEGER;
ALTER TABLE departments ADD COLUMN parking_zone VARCHAR(50);
ALTER TABLE users_app ADD COLUMN internal_directory_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_sla_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN fire_safety_code VARCHAR(20);
ALTER TABLE users_app ADD COLUMN manager_user_id INTEGER;
ALTER TABLE projects ADD COLUMN project_scope_doc_url TEXT;
ALTER TABLE project_members ADD COLUMN committee_member BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN peer_approved_status VARCHAR(50)