DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE,
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    address_street VARCHAR(100),
    address_city VARCHAR(50),
    address_zip VARCHAR(10)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(20),
    budget_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_medical_info TEXT;
ALTER TABLE employees ADD COLUMN previous_company VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN university_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN degree_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE employees ADD COLUMN employee_rank INTEGER;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_workspace_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN equipment_issued TEXT;
ALTER TABLE employees ADD COLUMN hardware_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN sabbatical_days INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN insurance_policy_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_identification_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN routing_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_permit_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN residence_permit_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN criminal_background_check_date DATE;
ALTER TABLE employees ADD COLUMN conflict_of_interest_disclosure TEXT;
ALTER TABLE employees ADD COLUMN signature_date DATE;