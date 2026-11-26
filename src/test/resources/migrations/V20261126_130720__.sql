DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    hired_date DATE,
    salary_grade INTEGER,
    is_admin BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES users(id),
    title VARCHAR(500) NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    status VARCHAR(50),
    complexity_level INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_history (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    previous_status VARCHAR(50),
    new_status VARCHAR(50),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON task_history TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON users TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE(status, actual_hours) ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reference_link VARCHAR(1000);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE task_history ADD COLUMN modifier_id INTEGER;
ALTER TABLE tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE users ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN tag_list VARCHAR(500);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100);
ALTER TABLE users ADD COLUMN full_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN partner_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE task_history ADD COLUMN comment_summary TEXT;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE users ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE tasks ADD COLUMN automated_testing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(100);
ALTER TABLE users ADD COLUMN linked_in_profile TEXT;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN availability_start_date DATE;
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN error_log_path TEXT;
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_end_date DATE;
ALTER TABLE tasks ADD COLUMN dependency_type VARCHAR(50);
ALTER TABLE users ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN sub_department_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN source_branch VARCHAR(100);
ALTER TABLE users ADD COLUMN certification_level VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN governance_board_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN target_os VARCHAR(50);
ALTER TABLE users ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN public_contact_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(255);
ALTER TABLE tasks ADD COLUMN architectural_impact_score INTEGER;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN accounting_unit VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_role_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN business_unit_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN board_column_index INTEGER;
ALTER TABLE users ADD COLUMN security_clearance_level VARCHAR(50)