DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    location_id INTEGER,
    office_floor INTEGER
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    birth_date DATE,
    hire_date DATE,
    employment_status VARCHAR(50),
    salary_tier INTEGER,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2),
    description TEXT,
    tag_list TEXT,
    is_internal BOOLEAN DEFAULT TRUE,
    confidentiality_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER,
    notes TEXT,
    complexity_score INTEGER,
    is_billable BOOLEAN DEFAULT TRUE,
    category_label VARCHAR(100),
    dependency_task_id INTEGER
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON users_profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

ALTER TABLE departments ADD COLUMN description_text TEXT;
ALTER TABLE departments ADD COLUMN internal_code_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);

ALTER TABLE users_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN github_username VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN certification_level VARCHAR(50);

ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN framework_used VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN customer_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN sla_hours INTEGER;

ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(50);

ALTER TABLE departments ADD COLUMN modified_by VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN modified_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN modified_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN modified_by VARCHAR(100);

ALTER TABLE departments ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;

ALTER TABLE departments ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;

ALTER TABLE departments ADD COLUMN audit_user VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN audit_user VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_user VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_user VARCHAR(100);

ALTER TABLE departments ADD COLUMN is_legacy BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN is_legacy BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_legacy BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_legacy BOOLEAN DEFAULT FALSE;

ALTER TABLE departments ADD COLUMN region_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;