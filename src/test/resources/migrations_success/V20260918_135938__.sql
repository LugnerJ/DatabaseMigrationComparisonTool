DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    internal_code CHAR(10) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    is_public BOOLEAN DEFAULT FALSE,
    metadata_notes TEXT
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    workload_percentage INTEGER,
    notes TEXT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    description TEXT,
    due_date DATE,
    completion_percentage INTEGER,
    is_urgent BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employees ALTER COLUMN job_title SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN status SET DATA TYPE VARCHAR(60);
ALTER TABLE project_tasks ALTER COLUMN status SET DATA TYPE VARCHAR(60);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN access_expiry_date DATE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN hr_representative VARCHAR(100);
ALTER TABLE employees ADD COLUMN residential_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN confidential_level INTEGER;
ALTER TABLE projects ADD COLUMN external_partner_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN primary_skill_tag VARCHAR(50);
ALTER TABLE project_members ADD COLUMN secondary_skill_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blockers_found BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN technical_debt_level INTEGER;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE projects ADD COLUMN completion_notes TEXT;
ALTER TABLE projects ADD COLUMN steering_committee_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN daily_standup_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN environment_used VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_pipeline_id VARCHAR(100)