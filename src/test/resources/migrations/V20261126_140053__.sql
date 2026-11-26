DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS staff_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    hq_city VARCHAR(100),
    hq_country VARCHAR(100)
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    floor_number INTEGER
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    emergency_contact VARCHAR(200),
    years_experience INTEGER,
    remote_preference BOOLEAN
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level VARCHAR(20),
    total_budget INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_effort INTEGER,
    actual_effort INTEGER
);

GRANT SELECT, INSERT, UPDATE ON companies TO manager_role;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON companies TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON employees TO staff_user;

ALTER TABLE companies ADD COLUMN website_url VARCHAR(500);
ALTER TABLE companies ADD COLUMN sector VARCHAR(100);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE company_departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE companies ADD COLUMN founded_year INTEGER;
ALTER TABLE companies ADD COLUMN public_listing_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN kpi_target_value NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE employee_profiles ADD COLUMN certification_list TEXT;
ALTER TABLE employee_profiles ADD COLUMN university_degree VARCHAR(255);
ALTER TABLE companies ADD COLUMN stock_ticker VARCHAR(10);
ALTER TABLE companies ADD COLUMN headquarters_address TEXT;
ALTER TABLE company_departments ADD COLUMN external_contact_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN review_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE employee_profiles ADD COLUMN skills_summary TEXT;
ALTER TABLE employee_profiles ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE companies ADD COLUMN ceo_name VARCHAR(200);
ALTER TABLE companies ADD COLUMN company_type VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN tax_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN testing_phase_notes TEXT;
ALTER TABLE project_members ADD COLUMN departure_reason TEXT;
ALTER TABLE project_members ADD COLUMN project_access_token VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE employee_profiles ADD COLUMN github_profile VARCHAR(500)