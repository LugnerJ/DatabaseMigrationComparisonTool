DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    deadline DATE,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_allocated DECIMAL(10, 2),
    start_date DATE,
    end_date DATE
);
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (name, budget, status, deadline, owner_id) VALUES ('Alpha', 50000.00, 'active', '2025-12-31', 1);
INSERT INTO projects (name, budget, status, deadline, owner_id) VALUES ('Beta', 75000.00, 'planning', '2026-06-30', 1);
INSERT INTO projects (name, budget, status, deadline, owner_id) VALUES ('Gamma', 120000.00, 'active', '2025-09-15', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup DB', 'Initialize base schema', 1, 1);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'API Design', 'Design REST endpoints', 2, 1);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (3, 'UI Mockups', 'Create wireframes', 3, 1);
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON users TO project_developer;
GRANT SELECT ON projects TO project_developer;
GRANT SELECT ON project_members TO project_developer;
GRANT SELECT ON project_tasks TO project_developer;
GRANT SELECT ON project_assignments TO project_developer;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completed_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN status_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE project_members ADD COLUMN internal_rank INTEGER;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by_manager BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN;
ALTER TABLE projects ADD COLUMN visibility_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_role_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier DECIMAL(5,2);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(20);
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN bug_severity VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN task_category_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_hours DECIMAL(10,2);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN skills_list TEXT;
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE users ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN code_repository_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN quality_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN current_project_count INTEGER;
ALTER TABLE project_members ADD COLUMN primary_skill_code VARCHAR(10);
ALTER TABLE users ADD COLUMN access_card_number VARCHAR(50);
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct DECIMAL(5,2);
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_earned DECIMAL(10,2);
ALTER TABLE project_members ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE project_members ADD COLUMN daily_standup_time TIME;
ALTER TABLE users ADD COLUMN salary_band VARCHAR(10);
ALTER TABLE users ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN total_planned_effort INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN manager_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN task_version_string VARCHAR(10);
ALTER TABLE project_members ADD COLUMN vacation_balance_days INTEGER;
ALTER TABLE project_members ADD COLUMN office_desk_id VARCHAR(20);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(512);
ALTER TABLE users ADD COLUMN bio_text TEXT;
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN assignee_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_test_result BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN completion_confirmation_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE project_members ADD COLUMN mentorship_status VARCHAR(20);
ALTER TABLE users ADD COLUMN login_attempts_count INTEGER;
ALTER TABLE users ADD COLUMN locked_out_until TIMESTAMP;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_audit_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN timesheet_submitted_date DATE;
ALTER TABLE project_assignments ADD COLUMN timesheet_approved_by_id INTEGER;
ALTER TABLE project_members ADD COLUMN role_description TEXT;
ALTER TABLE project_members ADD COLUMN team_id INTEGER;
ALTER TABLE users ADD COLUMN hardware_provisioning_id VARCHAR(50);
ALTER TABLE users ADD COLUMN software_license_tier VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN procurement_order_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_logic_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN historical_data_archive_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN project_access_expiry_date DATE;
ALTER TABLE project_members ADD COLUMN external_contributor_flag BOOLEAN