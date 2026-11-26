DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_user;
DROP USER IF EXISTS bob_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    preferences_theme VARCHAR(50),
    language_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    project_category VARCHAR(100),
    repository_url VARCHAR(500),
    documentation_link VARCHAR(500),
    status_code VARCHAR(20),
    metadata_info TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocked_reason TEXT,
    task_priority INTEGER,
    milestone_id INTEGER,
    audit_log TEXT,
    version_number INTEGER DEFAULT 1,
    environment_target VARCHAR(50),
    notes TEXT,
    created_by_user_id INTEGER REFERENCES user_profiles(user_id),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON user_profiles TO developer_role;

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE user_profiles ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_members ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_frequency_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN onboarding_date DATE;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN effort_complexity_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN skills_summary TEXT;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automated_testing_coverage_percent INTEGER;
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN code_review_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN quality_assurance_lead VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN developer_comments TEXT;
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN architectural_design_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN performance_metric_baseline INTEGER;
ALTER TABLE user_profiles ADD COLUMN last_password_update TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN legal_clearance_date DATE;
ALTER TABLE project_tasks ADD COLUMN log_file_path VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN timezone_offset INTEGER;
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN error_handling_protocol TEXT;
ALTER TABLE user_profiles ADD COLUMN authentication_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN business_value_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_allocation_id INTEGER;