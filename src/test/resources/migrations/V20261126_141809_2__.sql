DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_id VARCHAR(50),
    headquarters_city VARCHAR(100),
    annual_revenue NUMERIC(15, 2),
    employee_count INTEGER,
    website_url TEXT
);
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(12, 2),
    manager_name VARCHAR(100),
    office_location VARCHAR(100),
    is_operational BOOLEAN DEFAULT TRUE,
    extension_number VARCHAR(20),
    contact_email VARCHAR(255),
    description TEXT
);
CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    date_of_birth DATE,
    hire_date DATE,
    job_title VARCHAR(100),
    salary NUMERIC(10, 2),
    is_manager BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    bio TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(12, 2),
    completion_percentage INTEGER,
    lead_developer_id INTEGER REFERENCES profiles(id)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    profile_id INTEGER REFERENCES profiles(id),
    role_description VARCHAR(255),
    join_date DATE,
    weekly_hours INTEGER,
    access_level VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE,
    performance_rating INTEGER,
    comments TEXT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to_id INTEGER REFERENCES profiles(id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    priority VARCHAR(20),
    due_date TIMESTAMP,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    dependency_task_id INTEGER,
    notes TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;
ALTER TABLE organizations ADD COLUMN region VARCHAR(100);
ALTER TABLE organizations ADD COLUMN verified BOOLEAN DEFAULT FALSE;
ALTER TABLE organizations ADD COLUMN primary_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE profiles ADD COLUMN social_security_last_four VARCHAR(4);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN github_repo_url TEXT;
ALTER TABLE projects ADD COLUMN jira_ticket_prefix VARCHAR(10);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE organizations ADD COLUMN legacy_id INTEGER;
ALTER TABLE departments ADD COLUMN legacy_id INTEGER;
ALTER TABLE profiles ADD COLUMN legacy_id INTEGER;
ALTER TABLE projects ADD COLUMN legacy_id INTEGER;
ALTER TABLE project_members ADD COLUMN legacy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN legacy_id INTEGER;
ALTER TABLE organizations ADD COLUMN metadata_tags TEXT;
ALTER TABLE departments ADD COLUMN metadata_tags TEXT;
ALTER TABLE profiles ADD COLUMN metadata_tags TEXT;
ALTER TABLE projects ADD COLUMN metadata_tags TEXT;
ALTER TABLE project_members ADD COLUMN metadata_tags TEXT;
ALTER TABLE project_tasks ADD COLUMN metadata_tags TEXT;
ALTER TABLE organizations ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE profiles ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;