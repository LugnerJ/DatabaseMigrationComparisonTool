DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    founded_year INTEGER,
    hq_city VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50)
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    bio TEXT,
    years_experience INTEGER,
    highest_degree VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE
);

GRANT SELECT, INSERT, UPDATE ON companies TO manager_role;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT SELECT ON companies TO intern_user;

ALTER TABLE companies ADD COLUMN industry_sector VARCHAR(100);
ALTER TABLE companies ADD COLUMN annual_revenue BIGINT;
ALTER TABLE companies ADD COLUMN employee_count INTEGER;
ALTER TABLE companies ADD COLUMN office_floor_count INTEGER;
ALTER TABLE companies ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE companies ADD COLUMN website_url VARCHAR(500);
ALTER TABLE companies ADD COLUMN country_code CHAR(3);
ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(200);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE company_departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN contact_extension VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN salary_level INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN software_skills TEXT;
ALTER TABLE employee_profiles ADD COLUMN certification_list TEXT;
ALTER TABLE employee_profiles ADD COLUMN previous_employer VARCHAR(200);
ALTER TABLE employee_profiles ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employee_profiles ADD COLUMN portfolio_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN estimated_cost BIGINT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN technology_stack VARCHAR(500);
ALTER TABLE projects ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated_per_week INTEGER;
ALTER TABLE project_members ADD COLUMN start_date DATE;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN;
ALTER TABLE project_members ADD COLUMN access_level_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN status_update_note TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_path_link TEXT;
ALTER TABLE project_tasks ADD COLUMN hardware_requirement_list TEXT;
ALTER TABLE project_tasks ADD COLUMN software_license_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN internal_priority_index FLOAT;
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN integration_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN fallback_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archive_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN notification_preference VARCHAR(50)