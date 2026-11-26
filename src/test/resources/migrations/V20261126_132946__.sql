DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, UPDATE(completion_percentage) ON project_tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-10', 85000, 'Active');
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-05-15', 70000, 'Active');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO project_tasks VALUES (1, 1, 'Infrastructure Setup', 'Set up VPC and subnets', 1, '2023-02-01', 100);
INSERT INTO project_tasks VALUES (2, 1, 'Database Migration', 'Migrate production data', 1, '2023-06-01', 50);
INSERT INTO project_assignments VALUES (1, 1, 1, 'Lead Engineer', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN training_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot_id INTEGER;
ALTER TABLE employees ADD COLUMN locker_number INTEGER;
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN git_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN number_of_children INTEGER;
ALTER TABLE employees ADD COLUMN highest_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_attended VARCHAR(255);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN hobby_1 VARCHAR(100);
ALTER TABLE employees ADD COLUMN hobby_2 VARCHAR(100);
ALTER TABLE employees ADD COLUMN hobby_3 VARCHAR(100);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN personal_website TEXT;
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN is_manager BOOLEAN;
ALTER TABLE employees ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_active_directory_sync BOOLEAN;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN physical_access_permissions TEXT;
ALTER TABLE employees ADD COLUMN logical_access_permissions TEXT;
ALTER TABLE employees ADD COLUMN vacation_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN sick_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN overtime_hours_accrued NUMERIC(6, 2);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN dental_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN vesting_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN termination_reason VARCHAR(255);
ALTER TABLE employees ADD COLUMN exit_interview_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN asset_return_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN forward_email_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN final_paycheck_issued BOOLEAN;
ALTER TABLE employees ADD COLUMN severance_package_paid BOOLEAN;
ALTER TABLE employees ADD COLUMN archival_status BOOLEAN;
ALTER TABLE employees ADD COLUMN data_purge_date DATE;
ALTER TABLE employees ADD COLUMN signature_image_path TEXT;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN office_phone_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN seating_assignment VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN secondary_monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN peripheral_list TEXT;
ALTER TABLE employees ADD COLUMN software_licenses_assigned TEXT;
ALTER TABLE employees ADD COLUMN keycard_access_areas TEXT;
ALTER TABLE employees ADD COLUMN emergency_evacuation_floor INTEGER;
ALTER TABLE employees ADD COLUMN evacuation_assembly_point VARCHAR(100);
ALTER TABLE employees ADD COLUMN fire_safety_training_date DATE;
ALTER TABLE employees ADD COLUMN first_aid_certification_date DATE;
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN;
ALTER TABLE employees ADD COLUMN volunteering_hours_last_year NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN car_plate_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN bike_rack_assigned BOOLEAN;
ALTER TABLE employees ADD COLUMN locker_key_returned BOOLEAN;
ALTER TABLE employees ADD COLUMN company_card_number_masked VARCHAR(20);
ALTER TABLE employees ADD COLUMN corporate_travel_profile_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN frequent_flyer_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN hotel_loyalty_number VARCHAR(50)