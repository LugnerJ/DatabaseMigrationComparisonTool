DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    office_phone VARCHAR(20),
    emergency_contact VARCHAR(255),
    notes TEXT,
    skills TEXT[]
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1,
    budget_allocated INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    dependency_task_id INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_priority VARCHAR(20)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_primary VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_secondary VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(20);
ALTER TABLE employees ADD COLUMN laptop_serial VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN zoom_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN annual_leave_days INTEGER;
ALTER TABLE employees ADD COLUMN sick_leave_days INTEGER;
ALTER TABLE employees ADD COLUMN has_security_token BOOLEAN;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_donor BOOLEAN;
ALTER TABLE employees ADD COLUMN organ_donor BOOLEAN;
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN disabilities TEXT;
ALTER TABLE employees ADD COLUMN religious_holidays TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN blog_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN portfolio_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN alumni_of VARCHAR(255);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN highest_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN field_of_study VARCHAR(255);
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN max_project_capacity INTEGER;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN buddy_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN onboarding_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN equity_shares INTEGER;
ALTER TABLE employees ADD COLUMN stock_options INTEGER;
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN remote_work_stipend NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN travel_budget NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN training_budget NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN company_car_provided BOOLEAN;
ALTER TABLE employees ADD COLUMN has_meal_vouchers BOOLEAN;
ALTER TABLE employees ADD COLUMN commuting_allowance NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN cell_phone_reimbursement NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN internet_reimbursement NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN pet_insurance_discount BOOLEAN;
ALTER TABLE employees ADD COLUMN gym_membership_subsidized BOOLEAN;
ALTER TABLE employees ADD COLUMN child_care_support BOOLEAN;
ALTER TABLE employees ADD COLUMN parental_leave_remaining INTEGER;
ALTER TABLE employees ADD COLUMN sabbatical_eligibility_date DATE;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN feedback_summary TEXT;
ALTER TABLE employees ADD COLUMN special_achievements TEXT;
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN archive_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN data_privacy_consent BOOLEAN;
ALTER TABLE employees ADD COLUMN marketing_newsletter_opt_in BOOLEAN;
ALTER TABLE employees ADD COLUMN internal_wiki_page VARCHAR(255)