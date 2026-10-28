DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    hashed_password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    email_address VARCHAR(255),
    failed_login_attempts INTEGER DEFAULT 0,
    mfa_enabled BOOLEAN DEFAULT FALSE,
    account_locked BOOLEAN DEFAULT FALSE
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_auth(user_id),
    full_name VARCHAR(255),
    role_title VARCHAR(100),
    department_code VARCHAR(50),
    hire_date DATE,
    salary_grade INTEGER,
    office_location VARCHAR(100),
    reports_to_id INTEGER,
    skills_list VARCHAR(1000)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_amount NUMERIC(15, 2),
    client_name VARCHAR(255),
    status_code VARCHAR(20),
    priority_level INTEGER,
    owner_id INTEGER REFERENCES users_auth(user_id),
    description_text TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    assigned_to INTEGER REFERENCES users_auth(user_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE,
    completion_percentage INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE,
    task_notes TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_auth(user_id),
    comment_text TEXT,
    created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT TRUE,
    revision_number INTEGER DEFAULT 1,
    is_pinned BOOLEAN DEFAULT FALSE,
    sentiment_score REAL,
    attachment_ref VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    member_id INTEGER REFERENCES team_members(member_id),
    allocation_percentage INTEGER,
    start_assignment DATE,
    end_assignment DATE,
    assignment_role VARCHAR(100),
    is_active_assignment BOOLEAN DEFAULT TRUE,
    cost_center VARCHAR(50),
    notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_auth TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON team_members TO developer_role;

GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE users_auth ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN urgency_rating INTEGER;
ALTER TABLE team_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN read_by_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN category_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE team_members ADD COLUMN termination_date DATE;
ALTER TABLE task_comments ADD COLUMN encryption_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN workspace_id INTEGER;
ALTER TABLE users_auth ADD COLUMN bio_text TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE team_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE users_auth ADD COLUMN preferred_theme VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_identifier VARCHAR(50);
ALTER TABLE team_members ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN security_question_one VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE team_members ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN manager_approval_date DATE;
ALTER TABLE users_auth ADD COLUMN security_question_two VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE team_members ADD COLUMN work_phone VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(10, 2);
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE team_members ADD COLUMN home_address TEXT;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_priority INTEGER;
ALTER TABLE users_auth ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE team_members ADD COLUMN tax_id_masked VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_flag INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE users_auth ADD COLUMN profile_picture_path VARCHAR(512);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE team_members ADD COLUMN training_completed_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_size_kb INTEGER;
ALTER TABLE project_assignments ADD COLUMN sub_department_code VARCHAR(50);