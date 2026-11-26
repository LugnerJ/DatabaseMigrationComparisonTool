DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS junior_dev;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code INTEGER,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_email VARCHAR(255)
);
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE,
    dept_id INTEGER,
    access_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    joined_date DATE DEFAULT CURRENT_DATE,
    last_login_attempt TIMESTAMP,
    security_clearance VARCHAR(50),
    phone_extension INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_code VARCHAR(20) NOT NULL,
    project_name VARCHAR(500),
    owner_id INTEGER,
    priority_level INTEGER DEFAULT 5,
    start_date DATE,
    deadline_date DATE,
    status_flag VARCHAR(20),
    cost_center_id INTEGER,
    compliance_required BOOLEAN DEFAULT FALSE,
    documentation_path VARCHAR(1024),
    risk_assessment_score INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    assigned_to INTEGER,
    estimated_hours NUMERIC(8, 2),
    actual_hours NUMERIC(8, 2),
    completion_percentage INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE,
    created_by INTEGER,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    priority_marker VARCHAR(10),
    reference_id UUID DEFAULT gen_random_uuid()
);
CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE ROLE junior_dev WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON user_profiles TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO manager_role;
GRANT analyst_role TO manager_role;
GRANT manager_role TO junior_dev;
ALTER TABLE user_profiles ADD COLUMN internal_note TEXT;
ALTER TABLE user_profiles ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN region_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN office_building_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN hardware_id_assigned VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN performance_rating INTEGER;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN internal_audit_ref VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN infrastructure_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN support_contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN project_tags TEXT[];
ALTER TABLE projects ADD COLUMN primary_tech_stack VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN escalation_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN file_upload_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE project_tasks ADD COLUMN sprint_identifier VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN auto_notify_owner BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE departments ADD COLUMN remote_work_policy VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_floor_number INTEGER;
ALTER TABLE departments ADD COLUMN meeting_room_limit INTEGER;
ALTER TABLE departments ADD COLUMN secondary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN training_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN is_cross_functional BOOLEAN;
ALTER TABLE departments ADD COLUMN active_project_count INTEGER;
ALTER TABLE departments ADD COLUMN organizational_unit_code VARCHAR(20)