DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_salaries;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS employee_portal;
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_portal WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    address TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    capacity INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    manager_id INTEGER,
    office_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    base_salary NUMERIC(15, 2) NOT NULL,
    bonus NUMERIC(15, 2) DEFAULT 0,
    currency VARCHAR(10) DEFAULT 'USD',
    effective_date DATE NOT NULL,
    end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255) NOT NULL,
    role_description TEXT,
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_salaries TO hr_manager;
GRANT SELECT ON employees TO employee_portal;
GRANT SELECT ON project_assignments TO employee_portal;
INSERT INTO office_locations (name, address, city, country, capacity) VALUES ('Headquarters', '123 Tech Park', 'San Francisco', 'USA', 500);
INSERT INTO office_locations (name, address, city, country, capacity) VALUES ('EU Branch', '456 Innovation St', 'Berlin', 'Germany', 200);
INSERT INTO departments (department_name, office_id, budget) VALUES ('Engineering', 1, 5000000.00);
INSERT INTO departments (department_name, office_id, budget) VALUES ('Human Resources', 1, 1000000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title, status) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 1, 'Senior Engineer', 'Active');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title, status) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 2, 'HR Specialist', 'Active');
INSERT INTO employee_salaries (employee_id, base_salary, currency, effective_date) VALUES (1, 120000.00, 'USD', '2020-01-15');
INSERT INTO employee_salaries (employee_id, base_salary, currency, effective_date) VALUES (2, 85000.00, 'USD', '2021-03-22');
INSERT INTO project_assignments (employee_id, project_name, role_description, start_date, allocation_percentage) VALUES (1, 'Cloud Migration', 'Lead Architect', '2023-01-01', 100);
INSERT INTO project_assignments (employee_id, project_name, role_description, start_date, allocation_percentage) VALUES (1, 'Security Audit', 'Reviewer', '2023-06-01', 50);
INSERT INTO project_assignments (employee_id, project_name, role_description, start_date, allocation_percentage) VALUES (2, 'Corporate Wellness', 'Coordinator', '2023-02-01', 100);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN residence_address TEXT;
ALTER TABLE employees ADD COLUMN residence_city VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN has_children BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN system_role VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_desk_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN internal_rating INTEGER;
ALTER TABLE employees ADD COLUMN project_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN salary_review_month INTEGER;
ALTER TABLE employees ADD COLUMN contract_signed_date DATE;
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size NUMERIC(4, 1);
ALTER TABLE employees ADD COLUMN office_access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN company_car_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN software_licenses TEXT;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_background_check_date DATE;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN has_security_training BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_training_date DATE;
ALTER TABLE employees ADD COLUMN preferred_work_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_full_time BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN working_days_per_week INTEGER;
ALTER TABLE employees ADD COLUMN total_vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN total_sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_allowance NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_fund_account VARCHAR(100);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN life_insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN employee_notes TEXT;