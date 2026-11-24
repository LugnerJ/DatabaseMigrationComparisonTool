DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(100),
    department VARCHAR(100),
    office_location VARCHAR(100),
    phone_number VARCHAR(50),
    manager_id INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    client_name VARCHAR(255),
    priority_level INTEGER,
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    completed_at TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role VARCHAR(100),
    assigned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE users ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE users ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN effort_estimate_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_internal_only BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skills_required TEXT;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workspace_location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN security_badge_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN evaluation_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN peer_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN onboarding_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hardware_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN software_access_levels TEXT;
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN time_off_planned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN team_lead_assignment_date DATE;
ALTER TABLE project_assignments ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_group_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN audit_compliance_check BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN compliance_officer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_documentation_link TEXT;
ALTER TABLE project_assignments ADD COLUMN sprint_velocity_target INTEGER;
ALTER TABLE project_assignments ADD COLUMN weekly_standup_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN retrospective_participation BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN sprint_planning_role VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN backlog_management_rights BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN deployment_access_rights BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN infrastructure_access_rights BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN client_facing_role BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN client_contact_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN client_email_address VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN external_contractor_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN contract_end_date DATE;
ALTER TABLE project_assignments ADD COLUMN invoice_approval_rights BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN vendor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN insurance_valid BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN non_disclosure_agreement_signed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN background_check_cleared BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN certification_verified BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN last_compliance_audit_date DATE;
ALTER TABLE project_assignments ADD COLUMN data_privacy_training_completed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN cyber_security_training_completed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN software_license_agreement_acknowledged BOOLEAN DEFAULT TRUE