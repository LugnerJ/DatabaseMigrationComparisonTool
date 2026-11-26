DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS editor_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(100),
    manager_name VARCHAR(100),
    cost_center_code VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    description TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role_type VARCHAR(20),
    joined_date DATE,
    is_verified BOOLEAN DEFAULT FALSE,
    bio TEXT,
    last_login TIMESTAMP
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    assigned_role VARCHAR(50),
    access_level INTEGER,
    contribution_score FLOAT,
    join_date TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    details TEXT,
    difficulty_score INTEGER,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP,
    estimated_duration INTERVAL
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE editor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO editor_user;
GRANT SELECT ON departments TO editor_user;
GRANT SELECT ON projects TO editor_user;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN assigned_role SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments RENAME COLUMN budget TO annual_budget;
ALTER TABLE projects RENAME COLUMN description TO long_description;
ALTER TABLE user_profiles RENAME COLUMN bio TO user_biography;
ALTER TABLE project_members RENAME COLUMN contribution_score TO performance_metric;
ALTER TABLE project_tasks RENAME COLUMN details TO task_specifications;
ALTER TABLE departments ADD COLUMN region_code CHAR(5);
ALTER TABLE departments ADD COLUMN max_employee_count INTEGER;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE user_profiles ADD COLUMN office_desk_id VARCHAR(10);
ALTER TABLE project_members ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE project_members ADD COLUMN remote_worker BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN escalation_threshold INTEGER;
ALTER TABLE departments ALTER COLUMN annual_budget SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN is_public SET DEFAULT TRUE;
ALTER TABLE user_profiles ALTER COLUMN is_verified SET DEFAULT TRUE;
ALTER TABLE project_members ALTER COLUMN access_level SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments RENAME COLUMN office_location TO physical_address;
ALTER TABLE projects RENAME COLUMN status TO workflow_state;
ALTER TABLE user_profiles RENAME COLUMN first_name TO given_name;
ALTER TABLE project_members RENAME COLUMN join_date TO membership_start_ts;
ALTER TABLE project_tasks RENAME COLUMN deadline TO completion_deadline;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN fiscal_year_end DATE;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_access_token VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(30);
ALTER TABLE project_members ADD COLUMN certification_level INTEGER;
ALTER TABLE project_members ADD COLUMN clearance_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_tag_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN source_code_url VARCHAR(500)