DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS salary_records;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget_limit DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE salary_records (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    base_salary DECIMAL(15, 2),
    bonus_amount DECIMAL(15, 2),
    effective_date DATE,
    fiscal_year INTEGER
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON salary_records TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON salary_records TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (1, 'Engineering', 'NYC', 500000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (2, 'Human Resources', 'SFO', 200000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, job_title) VALUES (101, 'John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 'Software Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 2, '2019-03-22', 'HR Manager');
INSERT INTO salary_records (employee_id, base_salary, bonus_amount, effective_date, fiscal_year) VALUES (101, 95000.00, 5000.00, '2023-01-01', 2023);
INSERT INTO salary_records (employee_id, base_salary, bonus_amount, effective_date, fiscal_year) VALUES (102, 85000.00, 3000.00, '2023-01-01', 2023);
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_id) VALUES (101, '2023-12-01', 5, 'Excellent technical skills.', 999);
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_id) VALUES (102, '2023-12-01', 4, 'Great team leadership.', 999);
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, priority_level) VALUES (101, 'Migration Project', '2024-01-01', '2024-06-30', 1);
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, priority_level) VALUES (102, 'Compliance Audit', '2024-02-01', '2024-03-01', 2);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE salary_records ADD COLUMN currency_type VARCHAR(10) DEFAULT 'USD';
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20) DEFAULT 'In Progress';
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE salary_records ALTER COLUMN base_salary SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN training_recommendation TEXT;
ALTER TABLE project_assignments ADD COLUMN budget_allocated DECIMAL(15, 2);
ALTER TABLE salary_records ADD COLUMN bank_account_ref VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE salary_records ADD COLUMN pay_frequency VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_performance ADD COLUMN peer_review_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN deadline_extension_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN home_office_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE salary_records ADD COLUMN tax_withholding_rate DECIMAL(5, 4);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(15);
ALTER TABLE employee_performance ADD COLUMN improvement_plan_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE employees ADD COLUMN certifications_held TEXT;
ALTER TABLE project_assignments ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE salary_records ADD COLUMN last_payment_date DATE;
ALTER TABLE employees ADD COLUMN employee_status_code INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_group_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE salary_records ADD COLUMN net_pay_amount DECIMAL(15, 2);
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN hobby_interest TEXT;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE employee_performance ADD COLUMN career_path_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN agile_sprint_cycle_weeks INTEGER;
ALTER TABLE employees ADD COLUMN office_cubicle_number VARCHAR(10);
ALTER TABLE salary_records ADD COLUMN payment_method VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN sabbatical_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE salary_records ADD COLUMN deduction_total DECIMAL(15, 2);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN target_market_segment VARCHAR(50);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE salary_records ADD COLUMN account_number_hash TEXT;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN tool_stack_list TEXT;
ALTER TABLE employees ADD COLUMN vehicle_plate_number VARCHAR(15);
ALTER TABLE salary_records ADD COLUMN pay_cycle_start_date DATE;
ALTER TABLE departments ADD COLUMN utility_cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN vision_correction_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN sprint_methodology VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_location_timezone VARCHAR(50);
ALTER TABLE salary_records ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN maintenance_schedule_notes TEXT;
ALTER TABLE employees ADD COLUMN previous_employer_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN internal_client_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE salary_records ADD COLUMN quarterly_bonus_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN vaccination_status_record VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(20);
ALTER TABLE salary_records ADD COLUMN retirement_plan_contribution DECIMAL(15, 2);
ALTER TABLE departments ADD COLUMN fire_safety_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN bio_text TEXT;
ALTER TABLE project_assignments ADD COLUMN tech_debt_points INTEGER;
ALTER TABLE employees ADD COLUMN public_profile_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE salary_records ADD COLUMN tax_country_code CHAR(2);
ALTER TABLE departments ADD COLUMN primary_vendor_id INTEGER;
ALTER TABLE employees ADD COLUMN locker_assignment_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN documentation_link VARCHAR(255)