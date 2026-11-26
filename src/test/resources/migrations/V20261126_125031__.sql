DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(50),
    job_title VARCHAR(100),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours NUMERIC(5, 1),
    status VARCHAR(50),
    complexity_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description TEXT,
    assigned_date TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT, UPDATE(status) ON tasks TO staff_member;
GRANT SELECT ON project_assignments TO staff_member;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN driver_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN login_count INTEGER;
ALTER TABLE employees ADD COLUMN login_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN twitter_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN Slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN office_location VARCHAR(255);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN team_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN company_start_date DATE;
ALTER TABLE employees ADD COLUMN resignation_date DATE;
ALTER TABLE employees ADD COLUMN termination_reason TEXT;
ALTER TABLE employees ADD COLUMN benefits_package VARCHAR(100);
ALTER TABLE employees ADD COLUMN insurance_policy_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN highest_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN extra_note TEXT;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN peer_group_id INTEGER;
ALTER TABLE employees ADD COLUMN access_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN system_role VARCHAR(50)