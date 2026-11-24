DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    code_reference VARCHAR(50),
    head_of_department VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    role VARCHAR(50),
    department_id INTEGER REFERENCES departments(id),
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    salary_grade INTEGER,
    hired_date DATE,
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    address_zip VARCHAR(20),
    phone_number VARCHAR(30)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50),
    priority INTEGER,
    client_name VARCHAR(255),
    budget_allocated NUMERIC(15, 2),
    is_confidential BOOLEAN DEFAULT FALSE,
    notes TEXT
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_role VARCHAR(100),
    contribution_percentage INTEGER,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_category VARCHAR(100),
    complexity_score INTEGER,
    quality_assurance_required BOOLEAN DEFAULT TRUE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
ALTER TABLE users ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE users ADD COLUMN team_lead_id INTEGER REFERENCES users(id);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN job_title VARCHAR(150);
ALTER TABLE users ADD COLUMN office_building VARCHAR(100);
ALTER TABLE users ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN technical_debt_index INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN meeting_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE projects ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_check_date DATE;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sub_task_of INTEGER REFERENCES project_tasks(id);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES users(id);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES users(id);
ALTER TABLE project_tasks ADD COLUMN updated_by INTEGER REFERENCES users(id);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE departments ADD COLUMN physical_floor INTEGER;
ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(255);
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE departments ADD COLUMN cost_account_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_headquarter VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN access_key_required BOOLEAN DEFAULT FALSE;