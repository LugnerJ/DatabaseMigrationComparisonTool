DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS department_lead_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER department_lead_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    tax_identifier VARCHAR(100) UNIQUE,
    founded_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    registration_code INTEGER
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_amount NUMERIC(15, 2),
    job_title VARCHAR(100),
    department_id INTEGER
);
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    manager_employee_id INTEGER REFERENCES employees(employee_id),
    company_id INTEGER REFERENCES companies(company_id),
    office_room_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    budget_limit NUMERIC(20, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES company_departments(department_id),
    priority_level INTEGER,
    project_status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    join_date DATE,
    hours_allocated INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    deadline_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    estimated_effort_hours INTEGER,
    actual_effort_hours INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT ON companies TO department_lead_user;
GRANT SELECT ON employees TO department_lead_user;
GRANT SELECT ON company_departments TO department_lead_user;
GRANT SELECT ON projects TO department_lead_user;
GRANT SELECT ON project_members TO department_lead_user;
GRANT SELECT ON project_tasks TO department_lead_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN current_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN project_documentation_link TEXT;
ALTER TABLE projects ADD COLUMN technical_stack_description TEXT;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log_text TEXT;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE companies ADD COLUMN website_url VARCHAR(500);
ALTER TABLE companies ADD COLUMN ceo_name VARCHAR(255);
ALTER TABLE companies ADD COLUMN country_code VARCHAR(10);
ALTER TABLE companies ADD COLUMN revenue_last_year NUMERIC(20, 2);
ALTER TABLE companies ADD COLUMN employee_count INTEGER;
ALTER TABLE companies ADD COLUMN industry_sector VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN email_alias VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN phone_extension VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE company_departments ADD COLUMN mission_statement TEXT;