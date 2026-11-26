DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    department VARCHAR(100),
    last_login TIMESTAMP,
    phone_number VARCHAR(20),
    employee_code VARCHAR(50),
    office_location VARCHAR(100),
    manager_id INTEGER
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
    is_billable BOOLEAN,
    region VARCHAR(50),
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    tags VARCHAR(255),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN,
    attachment_path VARCHAR(500),
    sentiment_score NUMERIC(5, 2),
    thread_id INTEGER,
    mention_id INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100),
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level VARCHAR(50),
    department_head_approval BOOLEAN DEFAULT FALSE,
    reviewer_id INTEGER
);
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE users ADD COLUMN github_url VARCHAR(255);
ALTER TABLE users ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE users ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE users ADD COLUMN certifications VARCHAR(255);
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN regulatory_compliance_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN initial_estimate_hours INTEGER;
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE task_comments ADD COLUMN deleted_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN bonus_tier VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN offboarding_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN availability_start_time TIME;
ALTER TABLE project_assignments ADD COLUMN availability_end_time TIME;
ALTER TABLE project_assignments ADD COLUMN primary_skill_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN secondary_skill_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_feedback TEXT;
ALTER TABLE project_assignments ADD COLUMN peer_review_score NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN sprint_velocity_contribution INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN equipment_issued_ids TEXT;
ALTER TABLE project_assignments ADD COLUMN training_required_ids TEXT;
ALTER TABLE project_assignments ADD COLUMN incident_report_link VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN vacation_overlap_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_management_tool_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN confluence_space_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN meeting_frequency_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN communication_preference VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN work_from_home_days_per_week INTEGER;
ALTER TABLE project_assignments ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_expiry_date DATE;
ALTER TABLE project_assignments ADD COLUMN performance_rating_final NUMERIC(3, 1);
ALTER TABLE project_assignments ADD COLUMN skill_development_plan_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN internal_transfer_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN probation_end_date DATE;
ALTER TABLE project_assignments ADD COLUMN security_clearance_expiry_date DATE;
ALTER TABLE project_assignments ADD COLUMN badge_access_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN vehicle_registration_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN dietary_restrictions_info TEXT;
ALTER TABLE project_assignments ADD COLUMN health_insurance_plan_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN pension_fund_account_number VARCHAR(50)