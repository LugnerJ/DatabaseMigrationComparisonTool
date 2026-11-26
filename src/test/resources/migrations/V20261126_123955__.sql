DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS api_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);
CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    account_created DATE DEFAULT CURRENT_DATE,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    task_title VARCHAR(255) NOT NULL,
    task_details TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed_at TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER api_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO developer_role;
GRANT developer_role TO api_user;
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('jdoe', 'jdoe@example.com', 'John', 'Doe', 1);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('asmith', 'asmith@example.com', 'Alice', 'Smith', 1);
INSERT INTO projects (project_code, title, description, department_id) VALUES ('PROJ001', 'System Overhaul', 'Upgrade infrastructure', 1);
INSERT INTO projects (project_code, title, description, department_id) VALUES ('PROJ002', 'Ad Campaign', 'Summer launch', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 1, 'Database Migration', 'In Progress');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status) VALUES (1, 2, 'API Documentation', 'Pending');
ALTER TABLE user_profiles ADD COLUMN internal_rank VARCHAR(50) DEFAULT 'Junior';
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 40;
ALTER TABLE projects ADD COLUMN kpi_target NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN years_experience INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE user_profiles ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_manager_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN holiday_schedule_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN rejection_reason TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_members ADD COLUMN sub_team_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN social_security_fragment VARCHAR(4);
ALTER TABLE projects ADD COLUMN launch_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE departments ADD COLUMN primary_ledger_account VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE project_members ADD COLUMN join_date DATE;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN manager_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN wiki_url TEXT;
ALTER TABLE project_members ADD COLUMN notice_period_days INTEGER;
ALTER TABLE departments ADD COLUMN internal_rating_index NUMERIC(3, 1);
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN skill_tags TEXT;
ALTER TABLE projects ADD COLUMN git_repository_link TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN status_update_frequency VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_points INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN emergency_access BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE user_profiles ADD COLUMN gender_identity VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_time_estimate_minutes INTEGER;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN legacy_system_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_check_passed BOOLEAN;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN executive_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN work_from_home_percentage INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN client_segment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN activity_log TEXT;
ALTER TABLE departments ADD COLUMN internet_speed_mbps INTEGER;
ALTER TABLE user_profiles ADD COLUMN vehicle_plate_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN project_color_code VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN final_deliverable_path TEXT;
ALTER TABLE departments ADD COLUMN network_subnet_range VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN work_segment_id INTEGER;
ALTER TABLE departments ADD COLUMN parking_zone VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN dietary_preferences TEXT;
ALTER TABLE projects ADD COLUMN market_opportunity_value NUMERIC(18, 2);
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE departments ADD COLUMN cleaning_crew_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN shirt_size VARCHAR(5);
ALTER TABLE projects ADD COLUMN strategic_importance_index INTEGER;
ALTER TABLE project_tasks ADD COLUMN urgency_level VARCHAR(20)