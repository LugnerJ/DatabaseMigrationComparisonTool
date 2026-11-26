DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    internal_code VARCHAR(20) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    established_date DATE DEFAULT CURRENT_DATE,
    head_of_department VARCHAR(100)
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    bio TEXT,
    is_admin BOOLEAN DEFAULT FALSE,
    office_location VARCHAR(100),
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES user_profiles(user_id),
    budget_allocated NUMERIC(15, 2),
    priority_level INTEGER CHECK (priority_level >= 1 AND priority_level <= 5),
    tags TEXT[]
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    deadline TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    difficulty_rating SMALLINT,
    phase VARCHAR(50)
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

INSERT INTO company_departments (name, internal_code, budget, head_of_department) 
VALUES ('Engineering', 'ENG-001', 500000.00, 'Alice Smith');

INSERT INTO company_departments (name, internal_code, budget, head_of_department) 
VALUES ('Marketing', 'MKT-001', 250000.00, 'Bob Jones');

INSERT INTO user_profiles (username, email, department_id, bio, is_admin) 
VALUES ('jdoe', 'jdoe@example.com', 1, 'Senior Backend Developer', FALSE);

INSERT INTO user_profiles (username, email, department_id, bio, is_admin) 
VALUES ('admin_user', 'admin@example.com', 1, 'System Administrator', TRUE);

INSERT INTO projects (title, description, start_date, status, manager_id, priority_level) 
VALUES ('Database Migration', 'Migrating legacy system', '2023-01-01', 'active', 2, 1);

INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline, estimated_hours, phase) 
VALUES (1, 1, 'Setup Schema', '2023-02-01', 20, 'Initial');

INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline, estimated_hours, phase) 
VALUES (1, 1, 'Data Validation', '2023-03-01', 40, 'Migration');

INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline, estimated_hours, phase) 
VALUES (1, 1, 'Unit Testing', '2023-04-01', 30, 'Testing');

INSERT INTO project_members (project_id, user_id, role, is_lead) 
VALUES (1, 1, 'Developer', FALSE);

INSERT INTO project_members (project_id, user_id, role, is_lead) 
VALUES (1, 2, 'Project Manager', TRUE);

ALTER TABLE user_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'normal';
ALTER TABLE company_departments ADD COLUMN region VARCHAR(50) DEFAULT 'Global';
ALTER TABLE user_profiles ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE company_departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN location_id INTEGER;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN skills TEXT[];
ALTER TABLE company_departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE user_profiles ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE company_departments ADD COLUMN reporting_line_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN operational_status VARCHAR(20) DEFAULT 'active';
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20) DEFAULT 'restricted';
ALTER TABLE project_tasks ADD COLUMN work_category VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_log_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN salary_band VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN access_level_id INTEGER;
ALTER TABLE company_departments ADD COLUMN yearly_growth_target NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN physical_office_address TEXT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500)