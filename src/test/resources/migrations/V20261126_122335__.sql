DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    rank_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    priority_score INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT manager_role TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'New York', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Design', 'San Francisco', 250000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2022-01-10', 85000.00, 1, 3);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2023-03-15', 92000.00, 1, 4);

INSERT INTO projects VALUES (5001, 'Cloud Migration', '2024-01-01', '2024-12-31', 'High', 1);
INSERT INTO projects VALUES (5002, 'UI Overhaul', '2024-02-01', '2024-06-01', 'Medium', 2);

INSERT INTO tasks VALUES (9001, 5001, 101, 'Setup CI/CD pipeline', '2024-05-01 17:00:00', 'In Progress', 9);
INSERT INTO tasks VALUES (9002, 5001, 102, 'Database Schema update', '2024-05-10 17:00:00', 'Pending', 8);

INSERT INTO task_comments VALUES (1, 9001, 101, 'Pipeline is running', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (2, 9001, 102, 'Looks good, merge it', CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (10, 5001, 101, 'Lead Engineer', '2024-01-01');
INSERT INTO project_assignments VALUES (11, 5001, 102, 'Architect', '2024-01-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN license_plate VARCHAR(15);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN office_building_number INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN retirement_plan_id INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN union_chapter_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_work_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_company_car BOOLEAN;
ALTER TABLE employees ADD COLUMN company_car_make VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_car_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN annual_bonus_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN certifications_held TEXT;
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN military_service_history TEXT;
ALTER TABLE employees ADD COLUMN highest_education_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_floor_number INTEGER;
ALTER TABLE employees ADD COLUMN is_on_probation BOOLEAN;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating_score NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN company_laptop_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_phone_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_key_access BOOLEAN;
ALTER TABLE employees ADD COLUMN mentor_employee_id INTEGER;
ALTER TABLE employees ADD COLUMN mentee_count INTEGER;
ALTER TABLE employees ADD COLUMN base_compensation_currency VARCHAR(5);
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_full_time_equivalent BOOLEAN;
ALTER TABLE employees ADD COLUMN current_contract_end_date DATE;
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN is_resident_alien BOOLEAN;
ALTER TABLE employees ADD COLUMN bank_account_last_four VARCHAR(4);
ALTER TABLE employees ADD COLUMN bank_routing_number_last_four VARCHAR(4);
ALTER TABLE employees ADD COLUMN payroll_frequency VARCHAR(20);
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN stock_options_vested INTEGER;
ALTER TABLE employees ADD COLUMN next_vesting_date DATE;
ALTER TABLE employees ADD COLUMN has_signing_bonus BOOLEAN;
ALTER TABLE employees ADD COLUMN signing_bonus_amount NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN is_eligible_for_overtime BOOLEAN;
ALTER TABLE employees ADD COLUMN overtime_multiplier NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN meal_allowance_per_day NUMERIC(8,2);
ALTER TABLE employees ADD COLUMN travel_allowance_limit NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN professional_membership_dues NUMERIC(8,2);
ALTER TABLE employees ADD COLUMN home_office_stipend NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN gym_membership_stipend NUMERIC(8,2);
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_allowance_monthly NUMERIC(8,2);
ALTER TABLE employees ADD COLUMN preferred_communication_channel VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN has_security_training_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN security_training_date DATE;
ALTER TABLE employees ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN data_access_role_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_account_locked BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login_ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN account_created_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN account_updated_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN password_last_reset_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN is_mfa_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN recovery_email_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_theme_mode VARCHAR(20);
ALTER TABLE employees ADD COLUMN notification_preference_email BOOLEAN;
ALTER TABLE employees ADD COLUMN notification_preference_sms BOOLEAN;
ALTER TABLE employees ADD COLUMN notification_preference_push BOOLEAN;
ALTER TABLE employees ADD COLUMN user_timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE employees ADD COLUMN system_language_setting VARCHAR(10) DEFAULT 'en_US';
ALTER TABLE employees ADD COLUMN is_beta_tester BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN account_tier_level VARCHAR(20) DEFAULT 'Standard';