DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    tax_identifier VARCHAR(50) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE office_locations (
    location_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    country_code CHAR(2),
    postal_code VARCHAR(20)
);

CREATE TABLE company_departments (
    dept_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name VARCHAR(100) NOT NULL,
    budget_allocation DECIMAL(15, 2),
    manager_name VARCHAR(150)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES company_departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary DECIMAL(12, 2)
);

CREATE TABLE employee_profiles (
    profile_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    bio TEXT,
    linkedin_url VARCHAR(500),
    years_experience INT,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    dept_id INT REFERENCES company_departments(dept_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    priority_level INT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INT REFERENCES employees(emp_id),
    due_date DATE,
    priority VARCHAR(20)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON office_locations TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON organizations TO developer_user;
GRANT SELECT ON company_departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);

ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_total DECIMAL(15, 2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN reporting_manager_id INT;
ALTER TABLE projects ADD COLUMN infrastructure_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);

ALTER TABLE company_departments ADD COLUMN floor_number INT;
ALTER TABLE company_departments ADD COLUMN room_count INT;
ALTER TABLE company_departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE company_departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN maintenance_day DATE;
ALTER TABLE company_departments ADD COLUMN energy_rating INT;
ALTER TABLE company_departments ADD COLUMN fiber_optic_available BOOLEAN;
ALTER TABLE company_departments ADD COLUMN parking_spots_count INT;
ALTER TABLE company_departments ADD COLUMN server_room_id INT;

ALTER TABLE organizations ADD COLUMN registration_date DATE;
ALTER TABLE organizations ADD COLUMN region_code VARCHAR(10);
ALTER TABLE organizations ADD COLUMN website_url VARCHAR(500);
ALTER TABLE organizations ADD COLUMN headquarters_city VARCHAR(100);
ALTER TABLE organizations ADD COLUMN employee_count_estimate INT;
ALTER TABLE organizations ADD COLUMN industry_sector VARCHAR(255);
ALTER TABLE organizations ADD COLUMN stock_ticker VARCHAR(20);
ALTER TABLE organizations ADD COLUMN annual_revenue_target DECIMAL(18, 2);
ALTER TABLE organizations ADD COLUMN headquarters_address VARCHAR(500);
ALTER TABLE organizations ADD COLUMN primary_contact_email VARCHAR(255);