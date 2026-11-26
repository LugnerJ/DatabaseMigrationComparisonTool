DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS department_directory;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS junior_dev;
CREATE TABLE department_directory (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    floor_number INTEGER,
    office_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(200),
    email_address VARCHAR(255),
    dept_id INTEGER REFERENCES department_directory(dept_id),
    hire_date DATE,
    years_of_experience INTEGER,
    status VARCHAR(50),
    metadata_data TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(500) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    priority_level INTEGER,
    project_description TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assigned VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_notes TEXT
);
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE junior_dev WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON department_directory TO analyst_role;
GRANT SELECT ON user_profiles TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, INSERT ON project_tasks TO junior_dev;
INSERT INTO department_directory (dept_id, dept_name, floor_number, office_code) VALUES (1, 'Engineering', 3, 'ENG-001');
INSERT INTO department_directory (dept_id, dept_name, floor_number, office_code) VALUES (2, 'Data Science', 4, 'DS-001');
INSERT INTO department_directory (dept_id, dept_name, floor_number, office_code) VALUES (3, 'HR', 1, 'HR-001');
INSERT INTO user_profiles (username, full_name, email_address, dept_id, hire_date, years_of_experience, status) VALUES ('alice_dev', 'Alice Dev', 'alice@company.com', 1, '2020-01-10', 5, 'active');
INSERT INTO user_profiles (username, full_name, email_address, dept_id, hire_date, years_of_experience, status) VALUES ('bob_analyst', 'Bob Analyst', 'bob@company.com', 2, '2021-05-15', 3, 'active');
INSERT INTO projects (project_title, budget, start_date, owner_id, priority_level) VALUES ('System Migration', 50000.00, '2023-01-01', 1, 1);
INSERT INTO projects (project_title, budget, start_date, owner_id, priority_level) VALUES ('Analytics Dashboard', 25000.00, '2023-02-01', 2, 2);
INSERT INTO project_members (project_id, user_id, role_assigned, joined_date) VALUES (1, 1, 'Lead', CURRENT_TIMESTAMP);
INSERT INTO project_members (project_id, user_id, role_assigned, joined_date) VALUES (2, 2, 'Contributor', CURRENT_TIMESTAMP);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (1, 'Database Schema Setup', 1, '2023-03-01', FALSE, 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (2, 'Data Cleaning', 2, '2023-03-15', FALSE, 40);
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_code VARCHAR(10) DEFAULT 'LOW';
ALTER TABLE department_directory ADD COLUMN region_code VARCHAR(5);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER REFERENCES user_profiles(user_id);
ALTER TABLE projects ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE department_directory ADD COLUMN building_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE department_directory ADD COLUMN maintenance_schedule VARCHAR(200);
ALTER TABLE user_profiles ADD COLUMN office_phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_factor NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE department_directory ADD COLUMN access_level_required INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE department_directory ADD COLUMN renovation_year INTEGER;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE department_directory ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE department_directory ADD COLUMN network_subnet VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN security_clearance_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE department_directory ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN remote_working_status BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_trail_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE department_directory ADD COLUMN utility_cost_center INTEGER;
ALTER TABLE user_profiles ADD COLUMN laptop_asset_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_code INTEGER;
ALTER TABLE project_tasks ADD COLUMN urgency_score INTEGER;
ALTER TABLE department_directory ADD COLUMN fire_safety_zone VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN sponsor_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE department_directory ADD COLUMN air_quality_sensor_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE department_directory ADD COLUMN elevator_access_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN fitness_program_opt_in BOOLEAN;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN escalation_contact_id INTEGER;
ALTER TABLE department_directory ADD COLUMN janitorial_service_id VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN dietary_restriction_notes TEXT;
ALTER TABLE projects ADD COLUMN environmental_impact_score NUMERIC(4, 2);
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE department_directory ADD COLUMN room_capacity INTEGER;
ALTER TABLE user_profiles ADD COLUMN project_access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_contact_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE department_directory ADD COLUMN internet_speed_mbps INTEGER;
ALTER TABLE user_profiles ADD COLUMN skill_set_tags VARCHAR(500);
ALTER TABLE projects ADD COLUMN release_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN testing_environment_url VARCHAR(255);
ALTER TABLE department_directory ADD COLUMN emergency_exit_id VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_variance NUMERIC(5, 2);
ALTER TABLE department_directory ADD COLUMN temperature_setpoint NUMERIC(3, 1);
ALTER TABLE user_profiles ADD COLUMN work_from_home_percentage INTEGER;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN deployment_window_start TIMESTAMP;
ALTER TABLE department_directory ADD COLUMN power_backup_type VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_window_end TIMESTAMP;
ALTER TABLE department_directory ADD COLUMN lighting_automation_enabled BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN pension_fund_account VARCHAR(50);
ALTER TABLE projects ADD COLUMN api_gateway_endpoint VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_id VARCHAR(20);
ALTER TABLE department_directory ADD COLUMN meeting_room_count INTEGER;
ALTER TABLE user_profiles ADD COLUMN annual_leave_days_allocated INTEGER;
ALTER TABLE projects ADD COLUMN logging_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN automated_test_suite_id VARCHAR(50);
ALTER TABLE department_directory ADD COLUMN layout_blueprint_reference VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN overtime_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN secret_key_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_reference VARCHAR(50)