DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS project_departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    founded_year INT,
    region VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    tax_id VARCHAR(50)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name VARCHAR(255) NOT NULL,
    floor_number INT,
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100)
);

CREATE TABLE employee_profiles (
    profile_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    last_login TIMESTAMP,
    internal_rating INT
);

CREATE TABLE project_departments (
    project_dept_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    project_code VARCHAR(50),
    allocation_percentage FLOAT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_code VARCHAR(50),
    task_description TEXT,
    priority INT,
    deadline DATE,
    assigned_to INT REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    emp_id INT REFERENCES employees(emp_id),
    hours_logged INT,
    status_code VARCHAR(20)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON organizations TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON employee_profiles TO data_analyst;
GRANT SELECT ON project_departments TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE organizations ADD COLUMN meta_data TEXT;
ALTER TABLE organizations ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE organizations ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE organizations ADD COLUMN established_date DATE;
ALTER TABLE organizations ADD COLUMN revenue_scale INT;
ALTER TABLE organizations ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE organizations ADD COLUMN headquarters_city VARCHAR(100);

ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN target_growth FLOAT;
ALTER TABLE departments ADD COLUMN safety_rating INT;
ALTER TABLE departments ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE departments ADD COLUMN parking_spaces INT;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INT;

ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN certification_count INT;
ALTER TABLE employee_profiles ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN alumni_network_id VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN volunteer_hours INT;
ALTER TABLE employee_profiles ADD COLUMN public_profile_url TEXT;
ALTER TABLE employee_profiles ADD COLUMN profile_picture_url TEXT;

ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN technical_debt_note TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_id INT;
ALTER TABLE project_tasks ADD COLUMN repository_link TEXT;
ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(100);

ALTER TABLE project_assignments ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN reviewer_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN verification_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN work_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier FLOAT;