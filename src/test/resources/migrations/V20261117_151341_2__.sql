DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_email VARCHAR(255) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    years_of_experience INTEGER,
    security_clearance_level INTEGER,
    phone_number VARCHAR(20),
    date_of_birth DATE,
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    address_zip VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    is_remote BOOLEAN DEFAULT FALSE,
    preferred_language VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(150) NOT NULL,
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,
    priority_rank INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    project_code VARCHAR(20) UNIQUE,
    tags VARCHAR(500),
    client_name VARCHAR(200),
    billing_rate INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE,
    archived_at TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_title VARCHAR(200) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    task_type VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completion_notes TEXT,
    approval_status VARCHAR(50),
    reviewer_id INTEGER REFERENCES employees(employee_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO intern_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN bank_routing_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN citizenship_country VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN eye_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN hair_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE employees ADD COLUMN preferred_work_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN promotion_eligibility_date DATE;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN payroll_frequency VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_filing_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN dental_insurance_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN vision_insurance_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN life_insurance_coverage_amount INTEGER;
ALTER TABLE employees ADD COLUMN disability_coverage_amount INTEGER;
ALTER TABLE employees ADD COLUMN company_car_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN company_laptop_serial VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_phone_imei VARCHAR(50);
ALTER TABLE employees ADD COLUMN building_access_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN desk_location_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN daily_standup_time TIME;
ALTER TABLE employees ADD COLUMN commute_method VARCHAR(50);
ALTER TABLE employees ADD COLUMN commute_distance_miles NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN hobby_interests TEXT;
ALTER TABLE employees ADD COLUMN personality_type VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN;
ALTER TABLE employees ADD COLUMN organ_donor_status BOOLEAN;
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_action_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_module_progress INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN internet_stipend_amount INTEGER;
ALTER TABLE employees ADD COLUMN equipment_return_date DATE;
ALTER TABLE employees ADD COLUMN contract_end_date DATE;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN reference_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN reference_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN termination_reason VARCHAR(100);
ALTER TABLE employees ADD COLUMN rehire_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;