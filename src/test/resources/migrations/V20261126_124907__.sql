DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_generator;

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    head_of_dept VARCHAR(100),
    is_operational BOOLEAN DEFAULT TRUE,
    last_audit_date DATE,
    department_code VARCHAR(20) UNIQUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id),
    status VARCHAR(20),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(100),
    office_address VARCHAR(200),
    job_title VARCHAR(50),
    manager_id INTEGER,
    contract_type VARCHAR(20),
    internal_id UUID DEFAULT gen_random_uuid()
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    assigned_date DATE,
    completion_date DATE,
    allocation_percentage INTEGER,
    is_billable BOOLEAN,
    project_phase VARCHAR(20),
    lead_notes TEXT,
    priority_level INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT ON departments TO report_generator;
GRANT SELECT ON employees TO report_generator;
GRANT SELECT ON project_assignments TO report_generator;

INSERT INTO roles (role_name, access_level, description) VALUES ('Admin', 10, 'Full system access');
INSERT INTO roles (role_name, access_level, description) VALUES ('Manager', 5, 'Departmental oversight');
INSERT INTO roles (role_name, access_level, description) VALUES ('Employee', 1, 'Standard user access');

INSERT INTO departments (dept_name, location_code, budget, department_code) VALUES ('Engineering', 'NYC-01', 500000.00, 'ENG01');
INSERT INTO departments (dept_name, location_code, budget, department_code) VALUES ('Human Resources', 'NYC-02', 200000.00, 'HR01');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, role_id) VALUES ('Alice', 'Smith', 'alice.smith@company.com', '2020-01-15', 85000, 1, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, role_id) VALUES ('Bob', 'Jones', 'bob.jones@company.com', '2021-03-22', 65000, 1, 3);

INSERT INTO project_assignments (emp_id, project_name, assigned_date, allocation_percentage, is_billable) VALUES (1, 'Data Migration', '2023-05-01', 100, TRUE);
INSERT INTO project_assignments (emp_id, project_name, assigned_date, allocation_percentage, is_billable) VALUES (2, 'Legacy Maintenance', '2023-06-01', 50, TRUE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN github_url TEXT;
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN number_of_children INTEGER;
ALTER TABLE employees ADD COLUMN medical_condition_notes TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_card_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN hobby TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN highest_degree VARCHAR(50);
ALTER TABLE employees ADD COLUMN alma_mater VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN awards TEXT;
ALTER TABLE employees ADD COLUMN current_projects_count INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN shift_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN commute_distance_miles INTEGER;
ALTER TABLE employees ADD COLUMN commute_method VARCHAR(20);
ALTER TABLE employees ADD COLUMN training_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN reference_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN reference_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN resignation_notice_date DATE;
ALTER TABLE employees ADD COLUMN exit_interview_date DATE;
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN exit_reason TEXT;
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN safe_deposit_key_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN assigned_laptop_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN assigned_monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN assigned_phone_extension VARCHAR(10)