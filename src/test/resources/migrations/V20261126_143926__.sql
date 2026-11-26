DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_evaluations;
DROP TABLE IF EXISTS employee_benefits;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS finance_auditor;
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER finance_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    access_level INTEGER NOT NULL
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(250) NOT NULL,
    location VARCHAR(250),
    budget NUMERIC(15, 2)
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    role_id INTEGER REFERENCES roles(role_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_benefits (
    benefit_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    plan_name VARCHAR(200),
    coverage_amount INTEGER,
    start_date DATE
);
CREATE TABLE employee_evaluations (
    eval_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    evaluator_name VARCHAR(200),
    score INTEGER,
    comments TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER
);
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_evaluations TO hr_manager;
GRANT SELECT ON departments TO hr_manager;
GRANT SELECT ON roles TO hr_manager;
GRANT SELECT ON departments TO finance_auditor;
GRANT SELECT ON employees TO finance_auditor;
GRANT SELECT ON employee_benefits TO finance_auditor;
INSERT INTO roles (role_name, access_level) VALUES ('Manager', 10);
INSERT INTO roles (role_name, access_level) VALUES ('Developer', 5);
INSERT INTO roles (role_name, access_level) VALUES ('Analyst', 7);
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Building C', 250000.00);
INSERT INTO employees (first_name, last_name, email, role_id, dept_id) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 1);
INSERT INTO employees (first_name, last_name, email, role_id, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 2, 1);
INSERT INTO employees (first_name, last_name, email, role_id, dept_id) VALUES ('Alice', 'Johnson', 'alice.j@company.com', 3, 3);
INSERT INTO employee_benefits (emp_id, plan_name, coverage_amount, start_date) VALUES (1, 'Premium Health', 50000, '2023-01-01');
INSERT INTO employee_benefits (emp_id, plan_name, coverage_amount, start_date) VALUES (2, 'Basic Health', 25000, '2023-01-01');
INSERT INTO employee_benefits (emp_id, plan_name, coverage_amount, start_date) VALUES (3, 'Premium Health', 50000, '2023-02-15');
INSERT INTO employee_evaluations (emp_id, evaluator_name, score, comments) VALUES (1, 'System', 95, 'Excellent leadership.');
INSERT INTO employee_evaluations (emp_id, evaluator_name, score, comments) VALUES (2, 'John Doe', 88, 'Strong technical skills.');
INSERT INTO employee_evaluations (emp_id, evaluator_name, score, comments) VALUES (3, 'HR Dept', 92, 'Great analytical work.');
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, allocation_percentage) VALUES (1, 'Project Alpha', '2023-01-01', '2023-12-31', 100);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, allocation_percentage) VALUES (2, 'Project Beta', '2023-03-01', '2023-09-30', 50);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, allocation_percentage) VALUES (3, 'Project Gamma', '2023-04-01', '2024-01-01', 75);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employee_evaluations ADD COLUMN peer_review_score INTEGER;
ALTER TABLE employee_evaluations ADD COLUMN self_review_score INTEGER;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(200);
ALTER TABLE roles ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(50);
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_assignments ALTER COLUMN project_name SET DATA TYPE VARCHAR(300);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE roles ADD COLUMN can_approve_expenses BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_benefits ADD COLUMN provider_name VARCHAR(255);
ALTER TABLE employee_benefits ADD COLUMN monthly_premium NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE roles ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employee_evaluations ADD COLUMN action_plan TEXT;
ALTER TABLE employee_benefits ADD COLUMN annual_deductible NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN technical_stack VARCHAR(500);
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE roles ADD COLUMN training_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employee_benefits ADD COLUMN plan_tier VARCHAR(20);
ALTER TABLE employee_evaluations ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER;
ALTER TABLE roles ADD COLUMN department_id_default INTEGER;
ALTER TABLE employees ADD COLUMN linked_in_profile TEXT;
ALTER TABLE employees ADD COLUMN git_hub_username VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN budget_code VARCHAR(50);
ALTER TABLE employee_evaluations ADD COLUMN feedback_summary TEXT;
ALTER TABLE employee_benefits ADD COLUMN is_active_plan BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN is_suspended BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN max_salary_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN min_employees_required INTEGER;
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_evaluations ADD COLUMN is_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_benefits ADD COLUMN waiting_period_days INTEGER;
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE roles ADD COLUMN job_family VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN sprint_duration_weeks INTEGER;
ALTER TABLE employees ADD COLUMN has_security_card BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE roles ADD COLUMN hourly_rate_multiplier NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employee_benefits ADD COLUMN co_pay_amount NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN deliverable_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_tags TEXT;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(20);
ALTER TABLE roles ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_scope_summary TEXT;
ALTER TABLE employees ADD COLUMN medical_clearance_status VARCHAR(50);
ALTER TABLE employee_evaluations ADD COLUMN development_goals TEXT;
ALTER TABLE employees ADD COLUMN corporate_credit_card_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN overhead_percentage NUMERIC(5, 2);
ALTER TABLE roles ADD COLUMN is_system_role BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE employees ADD COLUMN travel_eligibility_status VARCHAR(50);
ALTER TABLE employee_benefits ADD COLUMN group_policy_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN union_membership_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_chat_handle VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE employee_evaluations ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_contractor VARCHAR(200);
ALTER TABLE roles ADD COLUMN access_expiry_date DATE;
ALTER TABLE employees ADD COLUMN is_remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN performance_rating_history TEXT;
ALTER TABLE employees ADD COLUMN exit_interview_date DATE;
ALTER TABLE employee_benefits ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_from_home_allowance_yn BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN legacy_role_code VARCHAR(20)