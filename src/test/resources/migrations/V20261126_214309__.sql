DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_assets;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code UUID DEFAULT gen_random_uuid(),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER DEFAULT 0,
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(50),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    office_location VARCHAR(200),
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE department_assets (
    asset_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    asset_name VARCHAR(255) NOT NULL,
    serial_number VARCHAR(100) UNIQUE,
    purchase_date DATE,
    status VARCHAR(50) DEFAULT 'available'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    budget_estimate NUMERIC(15, 2),
    assigned_dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending',
    complexity_score INTEGER DEFAULT 0,
    is_milestone BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN reporting_to INTEGER;
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_lead INTEGER;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE employees ALTER COLUMN first_name SET DEFAULT 'Unknown';
ALTER TABLE employees ALTER COLUMN last_name SET DEFAULT 'Unknown';
ALTER TABLE employee_profiles ALTER COLUMN skills SET DEFAULT ARRAY[]::text[];
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN task_description SET DEFAULT 'No description';
ALTER TABLE department_assets ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE departments ALTER COLUMN dept_name SET DEFAULT 'General';
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_members ALTER COLUMN joined_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE employee_profiles ALTER COLUMN years_experience SET DEFAULT 0;
ALTER TABLE department_assets ADD COLUMN maintenance_notes TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_address TEXT;
ALTER TABLE employees ADD COLUMN social_security_hash TEXT;
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(18, 2);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN certification_list TEXT[];
ALTER TABLE department_assets ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN audit_log_data TEXT;
ALTER TABLE departments ADD COLUMN internal_routing_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN linkedin_profile_url TEXT;
ALTER TABLE department_assets ADD COLUMN replacement_value NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN language_proficiencies TEXT[];
ALTER TABLE department_assets ADD COLUMN asset_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE projects ADD COLUMN objective_description TEXT;
ALTER TABLE employees ADD COLUMN vehicle_plate_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_permit_number VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN portfolio_link TEXT;
ALTER TABLE department_assets ADD COLUMN insurance_provider VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN personal_webpage TEXT;
ALTER TABLE department_assets ADD COLUMN warranty_expiry_date DATE;
ALTER TABLE project_tasks ADD COLUMN internal_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN building_access_badge_id VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN current_projects_count INTEGER;
ALTER TABLE department_assets ADD COLUMN room_assignment VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN completion_feedback TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN mentor_id INTEGER;
ALTER TABLE department_assets ADD COLUMN disposal_date DATE;
ALTER TABLE project_tasks ADD COLUMN review_date DATE;
ALTER TABLE projects ADD COLUMN management_approval_status BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN career_path_goal TEXT;
ALTER TABLE department_assets ADD COLUMN energy_rating_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_compliance_code VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employee_profiles ADD COLUMN publication_list TEXT[];
ALTER TABLE department_assets ADD COLUMN power_consumption_watts INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(100)