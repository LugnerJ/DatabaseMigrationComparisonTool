DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_security;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT,
    last_name TEXT,
    email TEXT UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE,
    performance_rating INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT,
    manager_id INTEGER REFERENCES employees(employee_id),
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    hours_worked INTEGER
);

CREATE TABLE users_security (
    user_id INTEGER PRIMARY KEY,
    username TEXT UNIQUE,
    hashed_password TEXT,
    access_level TEXT
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 101, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Human Resources', 150000.00, 102, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Marketing', 250000.00, 103, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (4, 'Sales', 300000.00, 104, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (5, 'Support', 120000.00, 105, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-10', 5);
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1, 85000, '2021-03-15', 4);
INSERT INTO employees VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 2, 70000, '2019-05-20', 3);
INSERT INTO employees VALUES (4, 'Diana', 'Prince', 'diana@company.com', 3, 90000, '2022-07-01', 5);
INSERT INTO employees VALUES (5, 'Edward', 'Norton', 'edward@company.com', 4, 80000, '2021-11-12', 4);

INSERT INTO projects VALUES (101, 'Cloud Migration', 1, '2023-01-01', '2023-12-31', 50000);
INSERT INTO projects VALUES (102, 'Data Analytics', 1, '2023-02-01', '2023-11-30', 75000);
INSERT INTO projects VALUES (103, 'Social Media Campaign', 4, '2023-03-01', '2023-09-30', 30000);

INSERT INTO project_tasks VALUES (1, 101, 'Setup VPC', 1, 1, 40);
INSERT INTO project_tasks VALUES (2, 101, 'Migrate DB', 1, 2, 80);
INSERT INTO project_tasks VALUES (3, 102, 'Dashboard Build', 2, 2, 120);
INSERT INTO project_tasks VALUES (4, 103, 'Content Creation', 2, 4, 60);

INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead', 160);
INSERT INTO project_assignments VALUES (2, 2, 101, 'Developer', 160);
INSERT INTO project_assignments VALUES (3, 2, 102, 'Data Analyst', 160);
INSERT INTO project_assignments VALUES (4, 4, 103, 'Manager', 160);

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN office_phone TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN tax_id TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN personal_email TEXT;
ALTER TABLE employees ADD COLUMN spouse_name TEXT;
ALTER TABLE employees ADD COLUMN education_level TEXT;
ALTER TABLE employees ADD COLUMN certification_info TEXT;
ALTER TABLE employees ADD COLUMN previous_experience_years INTEGER;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN login_count INTEGER;
ALTER TABLE employees ADD COLUMN system_role TEXT;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language TEXT;
ALTER TABLE employees ADD COLUMN time_zone TEXT;
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE employees ADD COLUMN ethnicity TEXT;
ALTER TABLE employees ADD COLUMN gender TEXT;
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE employees ADD COLUMN bank_account_number TEXT;
ALTER TABLE employees ADD COLUMN bank_routing_number TEXT;
ALTER TABLE employees ADD COLUMN base_salary_currency TEXT;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN stock_options INTEGER;
ALTER TABLE employees ADD COLUMN manager_id_legacy INTEGER;
ALTER TABLE employees ADD COLUMN employment_type TEXT;
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN desk_number INTEGER;
ALTER TABLE employees ADD COLUMN assigned_laptop_serial TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_number TEXT;
ALTER TABLE employees ADD COLUMN security_badge_id TEXT;
ALTER TABLE employees ADD COLUMN access_card_status TEXT;
ALTER TABLE employees ADD COLUMN is_keyholder BOOLEAN;
ALTER TABLE employees ADD COLUMN health_insurance_plan TEXT;
ALTER TABLE employees ADD COLUMN dental_insurance_plan TEXT;
ALTER TABLE employees ADD COLUMN vision_insurance_plan TEXT;
ALTER TABLE employees ADD COLUMN life_insurance_coverage NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN retirement_plan_contribution_pct NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN leave_balance_annual INTEGER;
ALTER TABLE employees ADD COLUMN leave_balance_sick INTEGER;
ALTER TABLE employees ADD COLUMN sabbatical_eligibility_date DATE;
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER;
ALTER TABLE employees ADD COLUMN internal_awards_count INTEGER;
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN allergy_info TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN work_permit_id TEXT;
ALTER TABLE employees ADD COLUMN driving_license_number TEXT;
ALTER TABLE employees ADD COLUMN driver_license_expiry_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_relationship TEXT;
ALTER TABLE employees ADD COLUMN secondary_emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN secondary_emergency_phone TEXT;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN union_id TEXT;
ALTER TABLE employees ADD COLUMN work_from_home_percentage INTEGER;
ALTER TABLE employees ADD COLUMN car_plate_number TEXT;
ALTER TABLE employees ADD COLUMN clothing_size TEXT;
ALTER TABLE employees ADD COLUMN favorite_team TEXT;
ALTER TABLE employees ADD COLUMN shoe_size NUMERIC(4,1);
ALTER TABLE employees ADD COLUMN room_preference TEXT;
ALTER TABLE employees ADD COLUMN seat_orientation TEXT;
ALTER TABLE employees ADD COLUMN requires_standing_desk BOOLEAN;
ALTER TABLE employees ADD COLUMN requires_ergonomic_chair BOOLEAN;
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN wifi_access_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN vpn_access_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN cloud_provider_access TEXT;
ALTER TABLE employees ADD COLUMN github_username TEXT;
ALTER TABLE employees ADD COLUMN jira_username TEXT;
ALTER TABLE employees ADD COLUMN slack_user_id TEXT;
ALTER TABLE employees ADD COLUMN confluence_user_id TEXT;
ALTER TABLE employees ADD COLUMN zoom_account_email TEXT;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN mfa_method TEXT;
ALTER TABLE employees ADD COLUMN password_last_reset TIMESTAMP;
ALTER TABLE employees ADD COLUMN account_locked_status BOOLEAN;
ALTER TABLE employees ADD COLUMN last_failed_login_attempt TIMESTAMP;
ALTER TABLE employees ADD COLUMN failed_login_count INTEGER;
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN public_profile_url TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_path TEXT;
ALTER TABLE employees ADD COLUMN signature_file_path TEXT;
ALTER TABLE employees ADD COLUMN employee_id_card_path TEXT;
ALTER TABLE employees ADD COLUMN contract_file_path TEXT;
ALTER TABLE employees ADD COLUMN background_check_status TEXT;
ALTER TABLE employees ADD COLUMN reference_check_status TEXT;
ALTER TABLE employees ADD COLUMN orientation_completion_date DATE;
ALTER TABLE employees ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE employees ADD COLUMN mentee_count INTEGER;
ALTER TABLE employees ADD COLUMN committee_memberships TEXT;
ALTER TABLE employees ADD COLUMN project_participation_years INTEGER;
ALTER TABLE employees ADD COLUMN last_performance_review_date DATE;