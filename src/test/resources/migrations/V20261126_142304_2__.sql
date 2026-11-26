DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_admin;
DROP USER IF EXISTS bob_dev;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_admin;
GRANT developer_role TO bob_dev;

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    floor_number INTEGER,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    deadline DATE,
    department_id INTEGER REFERENCES company_departments(department_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(profile_id),
    role_description VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    task_status VARCHAR(50),
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES user_profiles(profile_id)
);

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    severity_level INTEGER,
    affected_table VARCHAR(100),
    performed_by VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON system_audit_logs TO manager_role;

GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;

INSERT INTO company_departments (department_name, floor_number, budget) VALUES ('Engineering', 2, 500000.00);
INSERT INTO company_departments (department_name, floor_number, budget) VALUES ('Human Resources', 1, 150000.00);
INSERT INTO company_departments (department_name, floor_number, budget) VALUES ('Marketing', 3, 250000.00);

INSERT INTO user_profiles (username, email, bio) VALUES ('alice_admin', 'alice@company.com', 'System Administrator');
INSERT INTO user_profiles (username, email, bio) VALUES ('bob_dev', 'bob@company.com', 'Senior Developer');

INSERT INTO projects (title, department_id, priority_level) VALUES ('Cloud Migration', 1, 1);
INSERT INTO projects (title, department_id, priority_level) VALUES ('New Website', 3, 2);

INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');

INSERT INTO project_tasks (project_id, task_name, task_status, estimated_hours, assigned_to) VALUES (1, 'Setup DB', 'IN_PROGRESS', 40, 2);
INSERT INTO project_tasks (project_id, task_name, task_status, estimated_hours, assigned_to) VALUES (1, 'Write API', 'PENDING', 80, 2);

INSERT INTO system_audit_logs (event_type, severity_level, affected_table, performed_by, details) VALUES ('LOGIN', 1, 'user_profiles', 'alice_admin', 'System initialized');
INSERT INTO system_audit_logs (event_type, severity_level, affected_table, performed_by, details) VALUES ('TABLE_CREATE', 2, 'company_departments', 'alice_admin', 'Initial setup');
INSERT INTO system_audit_logs (event_type, severity_level, affected_table, performed_by, details) VALUES ('TABLE_CREATE', 2, 'user_profiles', 'alice_admin', 'Initial setup');
INSERT INTO system_audit_logs (event_type, severity_level, affected_table, performed_by, details) VALUES ('TABLE_CREATE', 2, 'projects', 'alice_admin', 'Initial setup');
INSERT INTO system_audit_logs (event_type, severity_level, affected_table, performed_by, details) VALUES ('TABLE_CREATE', 2, 'project_members', 'alice_admin', 'Initial setup');
INSERT INTO system_audit_logs (event_type, severity_level, affected_table, performed_by, details) VALUES ('TABLE_CREATE', 2, 'project_tasks', 'alice_admin', 'Initial setup');
INSERT INTO system_audit_logs (event_type, severity_level, affected_table, performed_by, details) VALUES ('TABLE_CREATE', 2, 'system_audit_logs', 'alice_admin', 'Initial setup');

ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE system_audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_audit_logs ADD COLUMN status_code INTEGER;
ALTER TABLE project_members ADD COLUMN start_date DATE;
ALTER TABLE project_members ADD COLUMN end_date DATE;
ALTER TABLE user_profiles ADD COLUMN employee_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE system_audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE project_members ADD COLUMN is_primary_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE user_profiles ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10,2);
ALTER TABLE project_members ADD COLUMN note TEXT;
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN access_role VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_category VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE system_audit_logs ADD COLUMN browser_name VARCHAR(100);
ALTER TABLE system_audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN slack_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN target_growth_rate NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE system_audit_logs ADD COLUMN response_time_ms INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN server_node VARCHAR(50);
ALTER TABLE project_members ADD COLUMN skill_set TEXT;
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN total_budget_spent NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN facility_type VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_modified_by_user_id INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN encryption_cipher VARCHAR(50);
ALTER TABLE system_audit_logs ADD COLUMN auth_method VARCHAR(50);
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN social_security_mask VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN governance_board_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_rating NUMERIC(3,1);
ALTER TABLE company_departments ADD COLUMN environmental_rating NUMERIC(3,1);
ALTER TABLE company_departments ADD COLUMN climate_control_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocking_issues_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE system_audit_logs ADD COLUMN request_payload_size INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN response_payload_size INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating NUMERIC(3,1);
ALTER TABLE project_members ADD COLUMN work_from_home_percentage INTEGER;
ALTER TABLE user_profiles ADD COLUMN timezone_offset INTEGER;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN archiver_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE company_departments ADD COLUMN waste_reduction_target NUMERIC(5,2);
ALTER TABLE company_departments ADD COLUMN recycling_bin_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN database_connection_pool VARCHAR(50);
ALTER TABLE system_audit_logs ADD COLUMN query_plan_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN overtime_hours_allowed INTEGER;
ALTER TABLE project_members ADD COLUMN leave_balance_days NUMERIC(5,1);
ALTER TABLE user_profiles ADD COLUMN certification_list TEXT;
ALTER TABLE user_profiles ADD COLUMN professional_license_number VARCHAR(100)