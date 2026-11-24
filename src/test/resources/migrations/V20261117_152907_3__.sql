DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department_code INT,
    rank_level INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_score INT,
    status_code VARCHAR(20),
    owner_id INT REFERENCES user_profiles(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    role_type VARCHAR(50),
    joined_date TIMESTAMP,
    contribution_weight FLOAT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES user_profiles(user_id),
    title VARCHAR(255),
    details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    complexity_index FLOAT,
    verification_status VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON user_profiles TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT, UPDATE(is_completed, details) ON project_tasks TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO user_profiles (username, email, first_name, last_name, department_code, rank_level) VALUES ('admin_user', 'admin@corp.com', 'System', 'Admin', 1, 10);
INSERT INTO user_profiles (username, email, first_name, last_name, department_code, rank_level) VALUES ('dev_one', 'dev1@corp.com', 'John', 'Doe', 2, 5);
INSERT INTO projects (project_name, description, budget, start_date, priority_score, status_code, owner_id) VALUES ('Alpha', 'Core Infrastructure', 50000.00, '2024-01-01', 10, 'ACTIVE', 1);
INSERT INTO projects (project_name, description, budget, start_date, priority_score, status_code, owner_id) VALUES ('Beta', 'Security Audit', 25000.00, '2024-02-01', 8, 'PENDING', 1);
INSERT INTO project_members (project_id, user_id, role_type, joined_date, contribution_weight) VALUES (1, 2, 'Lead', CURRENT_TIMESTAMP, 1.0);
INSERT INTO project_tasks (project_id, assigned_to, title, deadline, estimated_hours, complexity_index, verification_status) VALUES (1, 2, 'Setup DB', '2024-03-01', 20, 5.5, 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, title, deadline, estimated_hours, complexity_index, verification_status) VALUES (1, 2, 'Migration', '2024-03-15', 40, 7.2, 'PENDING');

ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_members ADD COLUMN hours_logged INT;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_count INT;
ALTER TABLE projects ADD COLUMN category_id INT;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN region_id INT;
ALTER TABLE project_tasks ADD COLUMN audit_notes TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_members ADD COLUMN supervisor_id INT;
ALTER TABLE user_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE projects ADD COLUMN release_version VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_level INT;
ALTER TABLE user_profiles ADD COLUMN license_key TEXT;
ALTER TABLE project_tasks ADD COLUMN review_count INT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN security_clearance INT;
ALTER TABLE project_tasks ADD COLUMN implementation_time INTERVAL;
ALTER TABLE projects ADD COLUMN parent_project_id INT;
ALTER TABLE project_members ADD COLUMN remote_access BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN severity_code INT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN daily_capacity_hours INT;
ALTER TABLE user_profiles ADD COLUMN preferred_timezone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_steps TEXT;
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(50);
ALTER TABLE project_members ADD COLUMN manager_id INT;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN regression_tested BOOLEAN;
ALTER TABLE projects ADD COLUMN operational_cost NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN project_role_desc TEXT;
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_window_start TIME;
ALTER TABLE project_members ADD COLUMN time_off_days INT;
ALTER TABLE user_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE project_tasks ADD COLUMN log_file_path TEXT;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN skill_set_id INT;
ALTER TABLE user_profiles ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN impact_score INT;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE project_members ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN tax_id_masked VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN bug_tracker_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating INT;
ALTER TABLE project_members ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN certifications TEXT;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE projects ADD COLUMN business_unit_id INT;
ALTER TABLE project_members ADD COLUMN vacation_balance INT;
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE project_tasks ADD COLUMN archival_status BOOLEAN;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_members ADD COLUMN probation_end_date DATE;
ALTER TABLE user_profiles ADD COLUMN termination_date DATE;
ALTER TABLE project_tasks ADD COLUMN quality_score INT;
ALTER TABLE projects ADD COLUMN geo_region_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN department_id INT;
ALTER TABLE user_profiles ADD COLUMN social_security_hash TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_id INT;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE user_profiles ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN data_integrity_check BOOLEAN;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_members ADD COLUMN availability_percent INT;
ALTER TABLE user_profiles ADD COLUMN mailing_address TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE projects ADD COLUMN stakeholder_group_id INT;
ALTER TABLE project_members ADD COLUMN security_token TEXT;
ALTER TABLE user_profiles ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN story_points INT;
ALTER TABLE projects ADD COLUMN encryption_level INT;
ALTER TABLE project_members ADD COLUMN hardware_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN;
ALTER TABLE projects ADD COLUMN security_scan_date DATE;
ALTER TABLE project_members ADD COLUMN software_access_list TEXT;
ALTER TABLE user_profiles ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INT;
ALTER TABLE projects ADD COLUMN auto_delete_enabled BOOLEAN;
ALTER TABLE project_members ADD COLUMN workstation_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE project_members ADD COLUMN building_access_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN entry_exit_date DATE;
ALTER TABLE project_tasks ADD COLUMN resource_group_id INT;
ALTER TABLE projects ADD COLUMN data_retention_days INT;
ALTER TABLE project_members ADD COLUMN fleet_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN language_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN exit_code INT;
ALTER TABLE projects ADD COLUMN service_level_agreement_days INT;
ALTER TABLE project_members ADD COLUMN vehicle_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN nationality VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INT;
ALTER TABLE projects ADD COLUMN vendor_id INT;
ALTER TABLE project_members ADD COLUMN seat_number VARCHAR(20)