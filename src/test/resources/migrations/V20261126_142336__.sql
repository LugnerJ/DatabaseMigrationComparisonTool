DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS hr_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    status VARCHAR(50),
    department_code VARCHAR(10) UNIQUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER,
    department_id INTEGER REFERENCES departments(id),
    client_name VARCHAR(255),
    contract_value NUMERIC(15, 2),
    project_type VARCHAR(100),
    internal_ref_number VARCHAR(50)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE,
    years_experience INTEGER,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    role_on_project VARCHAR(100),
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT,
    approval_status VARCHAR(50)
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO dev_user;

GRANT SELECT ON employees TO hr_user;
GRANT SELECT ON departments TO hr_user;

INSERT INTO departments (name, budget, location, department_code) VALUES ('Engineering', 500000.00, 'New York', 'ENG');
INSERT INTO departments (name, budget, location, department_code) VALUES ('Human Resources', 150000.00, 'San Francisco', 'HR');
INSERT INTO departments (name, budget, location, department_code) VALUES ('Marketing', 250000.00, 'Chicago', 'MKT');

INSERT INTO projects (title, description, start_date, budget_allocated, department_id, client_name) VALUES ('Alpha', 'Core infrastructure', '2023-01-01', 100000.00, 1, 'TechCorp');
INSERT INTO projects (title, description, start_date, budget_allocated, department_id, client_name) VALUES ('Beta', 'Campaign launch', '2023-06-01', 50000.00, 3, 'AdAgency');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, role) VALUES ('John', 'Doe', 'john.doe@example.com', '2022-01-01', 85000.00, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, role) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2022-03-15', 92000.00, 1, 'Engineering Lead');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, role) VALUES ('Bob', 'Brown', 'bob.brown@example.com', '2021-09-10', 60000.00, 2, 'HR Specialist');

INSERT INTO project_assignments (project_id, employee_id, role_on_project, hours_allocated) VALUES (1, 1, 'Developer', 40);
INSERT INTO project_assignments (project_id, employee_id, role_on_project, hours_allocated) VALUES (1, 2, 'Lead Developer', 40);
INSERT INTO project_assignments (project_id, employee_id, role_on_project, hours_allocated) VALUES (2, 1, 'Consultant', 10);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_hash TEXT;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN linked_in_profile TEXT;
ALTER TABLE employees ADD COLUMN github_profile TEXT;
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN disability_info TEXT;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN ethnicity VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN skill_tags TEXT[];
ALTER TABLE employees ADD COLUMN hobbies TEXT[];
ALTER TABLE employees ADD COLUMN emergency_address TEXT;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_permit_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN company_car_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating_last_year INTEGER;
ALTER TABLE employees ADD COLUMN performance_review_date DATE;
ALTER TABLE employees ADD COLUMN vacation_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN sick_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN university_degree VARCHAR(255);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN total_overtime_hours NUMERIC(8, 2);
ALTER TABLE employees ADD COLUMN has_security_training BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN union_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN employee_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_cycle VARCHAR(50);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN equipment_issued TEXT[];
ALTER TABLE employees ADD COLUMN building_access_zones TEXT[];
ALTER TABLE employees ADD COLUMN requires_wheelchair_access BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN shift_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_from_home_days_per_week INTEGER;
ALTER TABLE employees ADD COLUMN preferred_holiday_calendar VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_webpage VARCHAR(255);
ALTER TABLE employees ADD COLUMN portfolio_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN references_available BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN background_check_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE employees ADD COLUMN clearance_expiration_date DATE;
ALTER TABLE employees ADD COLUMN id_card_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_key_personnel BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_site_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN is_under_notice BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_agreement_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN ip_assignment_agreement_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN non_compete_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN nda_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_plan_enrolled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN yearly_training_hours_required INTEGER DEFAULT 20;
ALTER TABLE employees ADD COLUMN last_performance_feedback TEXT;
ALTER TABLE employees ADD COLUMN current_bonus_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN job_description_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN is_tax_resident BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN residency_permit_id VARCHAR(100)