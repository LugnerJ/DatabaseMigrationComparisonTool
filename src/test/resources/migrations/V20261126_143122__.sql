DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    role_description TEXT
);
CREATE TABLE employee_performance (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(200)
);
GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO service_app_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('HR', 1200000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 3000000.00, 'Chicago');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, salary, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 1, 'active', 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-05-20', 1, 'active', 92000, 'Architect');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, salary, job_title) VALUES ('Alice', 'Brown', 'alice.brown@example.com', '2021-03-10', 2, 'active', 70000, 'Recruiter');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, role_description) VALUES (1, 'Migration V1', '2023-01-01', '2023-12-31', 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, role_description) VALUES (2, 'Cloud Sync', '2023-06-01', '2024-06-01', 'Systems Architect');
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_name) VALUES (1, '2023-12-15', 5, 'Excellent performance', 'Manager A');
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_name) VALUES (2, '2023-12-20', 4, 'Very good contribution', 'Manager B');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN base_tax_rate NUMERIC(5, 4);
ALTER TABLE employees ADD COLUMN benefit_plan_id INTEGER;
ALTER TABLE employees ADD COLUMN office_cubicle VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN tertiary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN dependents_count INTEGER;
ALTER TABLE employees ADD COLUMN residency_country VARCHAR(100);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_expiry DATE;
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN employee_id_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN workspace_floor INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN dental_insurance_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN vision_insurance_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN commission_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN base_currency VARCHAR(3);
ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN weekly_hours_requirement INTEGER;
ALTER TABLE employees ADD COLUMN daily_break_minutes INTEGER;
ALTER TABLE employees ADD COLUMN commute_distance_miles NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN remote_work_days_allowed INTEGER;
ALTER TABLE employees ADD COLUMN equipment_issued TEXT;
ALTER TABLE employees ADD COLUMN software_licenses_assigned TEXT;
ALTER TABLE employees ADD COLUMN building_access_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE employees ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN next_review_due_date DATE;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN achievements_list TEXT;
ALTER TABLE employees ADD COLUMN volunteer_activity_interest TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN office_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE employees ADD COLUMN teams_group_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN project_management_tool_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN onboarding_completed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN reason_for_leaving VARCHAR(255);
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN signed_nda BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN signed_non_compete BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_last_four VARCHAR(4);
ALTER TABLE employees ADD COLUMN bank_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_withholding_allowances INTEGER;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_expiry_date DATE;
ALTER TABLE employees ADD COLUMN signed_code_of_conduct BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN assigned_mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN favorite_snack VARCHAR(100);
ALTER TABLE employees ADD COLUMN desk_color_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_meeting_hours_start TIME;
ALTER TABLE employees ADD COLUMN preferred_meeting_hours_end TIME;
ALTER TABLE employees ADD COLUMN time_zone_offset VARCHAR(10)