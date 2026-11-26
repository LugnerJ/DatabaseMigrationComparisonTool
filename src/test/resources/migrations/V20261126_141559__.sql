DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS project_manager;

CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    registration_date DATE DEFAULT CURRENT_DATE,
    revenue NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    hq_city VARCHAR(100),
    notes TEXT
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(12, 2),
    manager_name VARCHAR(100),
    floor_number INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary NUMERIC(10, 2),
    hire_date DATE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address VARCHAR(255),
    emergency_contact VARCHAR(100),
    blood_type VARCHAR(5),
    years_of_experience INT
);

CREATE TABLE employee_performance (
    performance_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    review_date DATE,
    rating INT,
    manager_comments TEXT,
    reviewer_name VARCHAR(100),
    goal_met BOOLEAN,
    bonus_amount NUMERIC(10, 2),
    review_cycle VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    allocated_hours INT,
    priority_level VARCHAR(20),
    manager_email VARCHAR(100)
);

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON companies TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_admin;

GRANT SELECT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO project_manager;

ALTER TABLE companies ADD COLUMN rating_score INT DEFAULT 0;
ALTER TABLE companies ADD COLUMN founding_year INT;
ALTER TABLE companies ADD COLUMN region VARCHAR(50);
ALTER TABLE companies ADD COLUMN primary_contact VARCHAR(100);
ALTER TABLE companies ADD COLUMN alternate_email VARCHAR(100);
ALTER TABLE companies ADD COLUMN website_url VARCHAR(255);
ALTER TABLE companies ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE companies ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE companies ADD COLUMN legal_status VARCHAR(50);
ALTER TABLE companies ADD COLUMN annual_tax_filing_date DATE;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_ext INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN team_capacity INT;
ALTER TABLE departments ADD COLUMN department_head_id INT;
ALTER TABLE departments ADD COLUMN meeting_room_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN hardware_budget NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN software_budget NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN maintenance_schedule_day VARCHAR(10);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(50);

ALTER TABLE employee_performance ADD COLUMN self_assessment_score INT;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE employee_performance ADD COLUMN next_review_due_date DATE;
ALTER TABLE employee_performance ADD COLUMN improvement_plan_needed BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN training_recommendation VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN mentoring_assigned_to VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN development_area_focus TEXT;
ALTER TABLE employee_performance ADD COLUMN completion_status VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN supervisor_approval_date TIMESTAMP;
ALTER TABLE employee_performance ADD COLUMN electronic_signature_id VARCHAR(100);

ALTER TABLE project_assignments ADD COLUMN milestone_count INT;
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN client_representative VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN technical_stack TEXT;
ALTER TABLE project_assignments ADD COLUMN repo_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INT;
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INT;
ALTER TABLE project_assignments ADD COLUMN last_updated_by VARCHAR(100)