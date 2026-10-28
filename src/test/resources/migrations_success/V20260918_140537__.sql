DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS app_user_acc;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    date_of_birth DATE,
    last_login TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    bio TEXT
);

CREATE TABLE department_staff (
    staff_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    joined_date DATE DEFAULT CURRENT_DATE,
    role_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 0,
    tags TEXT[]
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE ROLE analyst_role;
CREATE USER app_user_acc WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT analyst_role TO app_user_acc;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON users_profiles TO analyst_role;
GRANT SELECT ON department_staff TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

ALTER TABLE departments ADD COLUMN internal_note TEXT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE departments ADD COLUMN category_id INTEGER;
ALTER TABLE departments ADD COLUMN priority_rank INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);

ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN avatar_url VARCHAR(1024);
ALTER TABLE users_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN last_password_reset TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN home_address TEXT;

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(18, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN external_id UUID;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(2048);

ALTER TABLE project_tasks ADD COLUMN priority_score FLOAT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN effort_units VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN custom_metadata TEXT;
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE project_tasks ADD COLUMN workspace_id INTEGER;

ALTER TABLE department_staff ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN location_id INTEGER;
ALTER TABLE department_staff ADD COLUMN skills_list TEXT[];
ALTER TABLE department_staff ADD COLUMN base_salary NUMERIC(15, 2);
ALTER TABLE department_staff ADD COLUMN supervisor_id INTEGER;
ALTER TABLE department_staff ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE department_staff ADD COLUMN probation_end_date DATE;
ALTER TABLE department_staff ADD COLUMN access_level VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN certifications TEXT;