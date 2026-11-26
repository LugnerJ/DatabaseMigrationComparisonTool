DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(20) DEFAULT 'TODO',
    estimated_hours NUMERIC(5, 1),
    completed_at TIMESTAMP WITH TIME ZONE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT ON users_profiles TO manager_role;
GRANT SELECT, INSERT ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user;
GRANT developer_role TO app_user;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Design', 'Building B', 250000.00);

INSERT INTO users_profiles (user_id, username, email, dept_id) VALUES (101, 'alice_eng', 'alice@company.com', 1);
INSERT INTO users_profiles (user_id, username, email, dept_id) VALUES (102, 'bob_des', 'bob@company.com', 2);

INSERT INTO projects (project_id, title, description, start_date, manager_id) VALUES (500, 'Migration Project', 'Database migration tasks', '2023-01-01', 101);
INSERT INTO projects (project_id, title, description, start_date, manager_id) VALUES (501, 'UI Refresh', 'Update design system', '2023-02-01', 102);

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (500, 'Schema design', 3, 40.0);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (500, 'Data migration', 2, 80.5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (501, 'Wireframes', 1, 20.0);

ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'OPEN';
ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(5, 2) DEFAULT 0.0;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_note TEXT;
ALTER TABLE users_profiles ADD COLUMN office_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE users_profiles ADD COLUMN hire_date DATE;
ALTER TABLE departments ADD COLUMN primary_contact VARCHAR(100);
ALTER TABLE project_members ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'PUBLIC';
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_members ADD COLUMN department_assignment VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN contribution_ratio NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_members ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN metadata_info TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN workspace_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE project_members ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN access_level_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE project_tasks ADD COLUMN effort_actual NUMERIC(5, 1);
ALTER TABLE users_profiles ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(5) DEFAULT 'USD';
ALTER TABLE project_members ADD COLUMN skill_level INTEGER;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE projects ADD COLUMN external_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN password_reset_token VARCHAR(64);
ALTER TABLE departments ADD COLUMN is_active_dept BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN exit_date DATE;
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN board_column_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN session_token VARCHAR(128);
ALTER TABLE departments ADD COLUMN creation_reason VARCHAR(255);
ALTER TABLE project_members ADD COLUMN performance_rating NUMERIC(2, 1);
ALTER TABLE projects ADD COLUMN quality_score NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN task_sequence_number INTEGER;
ALTER TABLE users_profiles ADD COLUMN notification_preference VARCHAR(20) DEFAULT 'EMAIL';
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_members ADD COLUMN notes_on_member TEXT;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(255);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE users_profiles ADD COLUMN display_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN avatar_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN review_date DATE;
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN license_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE departments ADD COLUMN approval_date DATE;
ALTER TABLE project_members ADD COLUMN access_granted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN two_fa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN report_to_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN contract_id INTEGER;
ALTER TABLE projects ADD COLUMN custom_theme VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN visibility_type VARCHAR(20) DEFAULT 'INTERNAL';
ALTER TABLE users_profiles ADD COLUMN social_profile_url VARCHAR(255)