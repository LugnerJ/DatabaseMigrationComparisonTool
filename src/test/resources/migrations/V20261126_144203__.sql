DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS project_manager;

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_performance (
    perf_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER
);

INSERT INTO roles (role_id, role_name, access_level) VALUES (1, 'Engineer', 5);
INSERT INTO roles (role_id, role_name, access_level) VALUES (2, 'Manager', 10);
INSERT INTO roles (role_id, role_name, access_level) VALUES (3, 'HR', 15);

INSERT INTO departments (dept_id, dept_name, location_code) VALUES (10, 'Development', 'NY');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (20, 'Human Resources', 'SF');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, role_id, salary) 
VALUES (1, 'Alice', 'Smith', 'alice@company.com', 10, 2, 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, role_id, salary) 
VALUES (2, 'Bob', 'Jones', 'bob@company.com', 20, 3, 85000.00);

GRANT SELECT, INSERT, UPDATE ON TABLE employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_performance TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE project_assignments TO project_manager;
GRANT SELECT ON TABLE employees TO project_manager;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN office_building_id INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id_masked VARCHAR(20);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN commute_distance_miles INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN corporate_credit_card_limit NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN fleet_vehicle_id INTEGER;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN pension_plan_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_bonus_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN annual_leave_days INTEGER DEFAULT 20;
ALTER TABLE employees ADD COLUMN sick_leave_days INTEGER DEFAULT 10;
ALTER TABLE employees ADD COLUMN sabbatical_years_accrued INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN zoom_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN jira_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN confluence_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN cloud_provider_account_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN hardware_laptop_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN hardware_monitor_count INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN workstation_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN keycard_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN last_audit_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN data_privacy_consent BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN training_completion_date DATE;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN base_location_city VARCHAR(50);
ALTER TABLE employees ADD COLUMN citizenship_country VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiration_date DATE;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN signature_image_url TEXT;
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN employment_status_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN team_id INTEGER;
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN workday_start_time TIME;
ALTER TABLE employees ADD COLUMN workday_end_time TIME;
ALTER TABLE employees ADD COLUMN is_mentor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN mentee_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE employees ADD COLUMN professional_bio TEXT;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN office_floor_number INTEGER;