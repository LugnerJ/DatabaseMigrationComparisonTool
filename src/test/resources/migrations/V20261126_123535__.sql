DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(id),
    priority INT DEFAULT 1,
    budget_allocated INT
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    due_date DATE,
    assigned_to INT REFERENCES employees(id),
    complexity_score INT,
    notes TEXT
);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 400000, 'Boston');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john@example.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice@example.com', 2, 60000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bob@example.com', 3, 70000);

INSERT INTO projects (name, description, manager_id) VALUES ('Alpha', 'Core infrastructure migration', 1);
INSERT INTO projects (name, description, manager_id) VALUES ('Beta', 'New feature rollout', 2);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN previous_experience_years INT;
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_station_id INT;
ALTER TABLE employees ADD COLUMN parking_spot_id INT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN commute_distance_miles INT;
ALTER TABLE employees ADD COLUMN home_office_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_count INT;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN training_hours_completed INT;
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN fitness_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id_masked VARCHAR(20);
ALTER TABLE employees ADD COLUMN disability_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN sponsorship_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN account_locked_until TIMESTAMP;
ALTER TABLE employees ADD COLUMN login_attempts_count INT;
ALTER TABLE employees ADD COLUMN secondary_department_id INT;
ALTER TABLE employees ADD COLUMN mentor_id INT;
ALTER TABLE employees ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN secret_key_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN fingerprint_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN voice_print_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN eye_scan_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN retinal_scan_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_badge_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN corporate_credit_card_limit INT;
ALTER TABLE employees ADD COLUMN company_car_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN company_car_license_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN dental_plan_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN vision_plan_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN life_insurance_beneficiary VARCHAR(100);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN union_member_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INT;
ALTER TABLE employees ADD COLUMN sick_days_accrued INT;
ALTER TABLE employees ADD COLUMN remote_work_days_allowed INT;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN monitor_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN keyboard_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN mouse_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN headset_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN printer_access_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN conference_room_access_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN cafeteria_account_balance INT;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN jacket_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN safety_boots_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN hard_hat_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN eye_protection_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN hearing_protection_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN respirator_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN hazmat_training_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_expiry_date DATE;
ALTER TABLE employees ADD COLUMN current_project_count INT;
ALTER TABLE employees ADD COLUMN max_project_capacity INT;
ALTER TABLE employees ADD COLUMN internal_wiki_page_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN public_profile_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN bio_summary TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN volunteer_hours INT;
ALTER TABLE employees ADD COLUMN committee_memberships VARCHAR(255);
ALTER TABLE employees ADD COLUMN patent_count INT;
ALTER TABLE employees ADD COLUMN research_publications_count INT;
ALTER TABLE employees ADD COLUMN conference_presentations_count INT;
ALTER TABLE employees ADD COLUMN language_proficiencies VARCHAR(255);
ALTER TABLE employees ADD COLUMN professional_certifications VARCHAR(255);
ALTER TABLE employees ADD COLUMN active_project_role_count INT;
ALTER TABLE employees ADD COLUMN team_lead_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN annual_bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN equity_shares_count INT;
ALTER TABLE employees ADD COLUMN stock_options_granted INT;
ALTER TABLE employees ADD COLUMN vest_date DATE;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN rehirable_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN offboarding_complete_date DATE;
ALTER TABLE employees ADD COLUMN forward_mailing_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN separation_reason VARCHAR(100);
ALTER TABLE employees ADD COLUMN severance_package_amount INT;
ALTER TABLE employees ADD COLUMN COBRA_eligible_until DATE;
ALTER TABLE employees ADD COLUMN final_payroll_date DATE;
ALTER TABLE employees ADD COLUMN exit_survey_score INT;
ALTER TABLE employees ADD COLUMN equipment_returned_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN knowledge_transfer_complete BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN building_access_revoked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN email_access_revoked BOOLEAN DEFAULT FALSE