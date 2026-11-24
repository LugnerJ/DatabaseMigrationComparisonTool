DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'employee',
    salary_grade INTEGER DEFAULT 1,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES user_profiles(id),
    budget NUMERIC(12, 2) DEFAULT 0.00,
    deadline DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER DEFAULT 0
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_days INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_user_id INTEGER REFERENCES user_profiles(id)
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_reviewed_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_log_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN metadata_tags TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN resource_group_id INTEGER;

ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN security_clearance_level INTEGER;

ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN cost_estimate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN time_spent_hours NUMERIC(6, 2);
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived_date TIMESTAMP;

ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN physical_floor INTEGER;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_office_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN working_hours_start TIME;
ALTER TABLE departments ADD COLUMN working_hours_end TIME;

ALTER TABLE project_members ADD COLUMN role_description VARCHAR(255);
ALTER TABLE project_members ADD COLUMN permissions_level INTEGER;
ALTER TABLE project_members ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE project_members ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN project_mentor_id INTEGER;
ALTER TABLE project_members ADD COLUMN performance_review_date DATE;
ALTER TABLE project_members ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE project_members ADD COLUMN skill_tags TEXT;
ALTER TABLE project_members ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE project_members ADD COLUMN access_card_id VARCHAR(50)