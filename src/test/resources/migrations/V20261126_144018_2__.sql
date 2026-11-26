DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_records;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(200),
    budget NUMERIC(15, 2)
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES employee_records(employee_id),
    d_id INT REFERENCES departments(dept_id),
    role_title VARCHAR(50)
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    p_id INT REFERENCES projects(proj_id),
    task_desc TEXT,
    assigned_to INT REFERENCES employee_records(employee_id),
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    p_id INT REFERENCES projects(proj_id),
    e_id INT REFERENCES employee_records(employee_id),
    hours_allocated INT
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employee_records TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Building C', 300000.00);

INSERT INTO employee_records (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 85000.00);
INSERT INTO employee_records (first_name, last_name, email, salary) VALUES ('Bob', 'Jones', 'bob.jones@corp.com', 72000.00);
INSERT INTO employee_records (first_name, last_name, email, salary) VALUES ('Charlie', 'Brown', 'charlie.brown@corp.com', 95000.00);

INSERT INTO projects (title, start_date, end_date, priority) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1);
INSERT INTO projects (title, start_date, end_date, priority) VALUES ('Security Audit', '2024-02-01', '2024-06-01', 2);

INSERT INTO project_tasks (p_id, task_desc, assigned_to, status) VALUES (1, 'Setup VPC', 1, 'In Progress');
INSERT INTO project_tasks (p_id, task_desc, assigned_to, status) VALUES (1, 'Configure Load Balancers', 2, 'Pending');
INSERT INTO project_tasks (p_id, task_desc, assigned_to, status) VALUES (2, 'Review Access Logs', 3, 'Completed');

INSERT INTO project_assignments (p_id, e_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (p_id, e_id, hours_allocated) VALUES (1, 2, 30);
INSERT INTO project_assignments (p_id, e_id, hours_allocated) VALUES (2, 3, 20);

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN city VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN state VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5, 2);
ALTER TABLE department_staff ADD COLUMN start_date DATE;
ALTER TABLE department_staff ADD COLUMN end_date DATE;
ALTER TABLE department_staff ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE department_staff ADD COLUMN reporting_line_id INT;
ALTER TABLE department_staff ADD COLUMN office_number VARCHAR(10);
ALTER TABLE department_staff ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_records ADD COLUMN allergies TEXT;
ALTER TABLE employee_records ADD COLUMN internal_notes TEXT;
ALTER TABLE employee_records ADD COLUMN performance_rating INT;
ALTER TABLE employee_records ADD COLUMN years_of_experience INT;
ALTER TABLE employee_records ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN skill_set TEXT;
ALTER TABLE employee_records ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN language_proficiency TEXT;
ALTER TABLE employee_records ADD COLUMN travel_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_records ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_records ADD COLUMN last_review_date DATE;
ALTER TABLE employee_records ADD COLUMN next_review_date DATE;
ALTER TABLE employee_records ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employee_records ADD COLUMN stock_options INT;
ALTER TABLE employee_records ADD COLUMN access_level_code INT;
ALTER TABLE employee_records ADD COLUMN clearance_status VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN office_code VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN building_id INT;
ALTER TABLE employee_records ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN cafeteria_plan_id INT;
ALTER TABLE employee_records ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN dental_insurance_plan VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN vision_insurance_plan VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN retirement_plan_contribution NUMERIC(5, 2);
ALTER TABLE employee_records ADD COLUMN direct_deposit_account_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN primary_bank_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN ip_address_assignment VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN hardware_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN software_license_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN security_badge_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN training_status_id INT;
ALTER TABLE employee_records ADD COLUMN disciplinary_record_id INT;
ALTER TABLE employee_records ADD COLUMN commendations_count INT;
ALTER TABLE employee_records ADD COLUMN sabbatical_balance INT;
ALTER TABLE employee_records ADD COLUMN vacation_days_accrued NUMERIC(5, 1);
ALTER TABLE employee_records ADD COLUMN sick_days_accrued NUMERIC(5, 1);
ALTER TABLE employee_records ADD COLUMN personal_days_accrued NUMERIC(5, 1);
ALTER TABLE employee_records ADD COLUMN last_promotion_date DATE;
ALTER TABLE employee_records ADD COLUMN previous_title VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN exit_date DATE;
ALTER TABLE employee_records ADD COLUMN exit_interview_completed BOOLEAN;
ALTER TABLE employee_records ADD COLUMN rehire_eligible BOOLEAN;
ALTER TABLE employee_records ADD COLUMN termination_reason VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN payroll_cycle_id INT;
ALTER TABLE employee_records ADD COLUMN tax_filing_status VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN state_tax_withholding_rate NUMERIC(5, 2);
ALTER TABLE employee_records ADD COLUMN federal_tax_withholding_rate NUMERIC(5, 2);
ALTER TABLE employee_records ADD COLUMN union_member BOOLEAN;
ALTER TABLE employee_records ADD COLUMN collective_bargaining_group VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN citizenship_status VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employee_records ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN passport_expiry_date DATE;
ALTER TABLE employee_records ADD COLUMN military_service_years INT;
ALTER TABLE employee_records ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE employee_records ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employee_records ADD COLUMN accommodation_requirements TEXT;
ALTER TABLE employee_records ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN diversity_category VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN community_involvement_hours INT;
ALTER TABLE employee_records ADD COLUMN mentorship_status VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN mentorship_program_participation BOOLEAN;
ALTER TABLE employee_records ADD COLUMN internal_wiki_page_link TEXT;
ALTER TABLE employee_records ADD COLUMN social_media_link TEXT;
ALTER TABLE employee_records ADD COLUMN portfolio_url TEXT