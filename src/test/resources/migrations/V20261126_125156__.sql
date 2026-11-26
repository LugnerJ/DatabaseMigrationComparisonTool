DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status_code VARCHAR(20),
    priority_level INTEGER,
    description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    tags VARCHAR(255)
);

INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Engineering', 'Building A', 1001);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Marketing', 'Building B', 2002);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Human Resources', 'Building C', 3003);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, role_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-10', 95000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, role_title) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-15', 75000, 1, 'Junior Developer');

INSERT INTO projects (project_name, start_date, manager_id, status_code, priority_level) VALUES ('Database Migration', '2023-01-01', 1, 'IN_PROGRESS', 1);
INSERT INTO projects (project_name, start_date, manager_id, status_code, priority_level) VALUES ('Cloud Infrastructure', '2023-06-01', 1, 'PLANNING', 2);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Schema Design', 2, '2023-12-01', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Data Validation', 2, '2023-12-15', 20);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN military_service BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN workspace_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_card_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN marriage_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN number_of_children INTEGER;
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN retirement_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN dental_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN vision_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN life_insurance_amount INTEGER;
ALTER TABLE employees ADD COLUMN disability_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE employees ADD COLUMN commission_rate NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN stock_options INTEGER;
ALTER TABLE employees ADD COLUMN vesting_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN termination_reason VARCHAR(255);
ALTER TABLE employees ADD COLUMN exit_interview_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN rehire_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN performance_rating_last_year INTEGER;
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN equipment_assignment_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN software_access_levels VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_clearance_expiry DATE;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN project_participation_count INTEGER;
ALTER TABLE employees ADD COLUMN award_count INTEGER;
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN onboarding_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN exit_process_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN comments TEXT;
ALTER TABLE employees ADD COLUMN record_modified_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN record_modified_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN branch_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN organization_unit VARCHAR(50);
ALTER TABLE employees ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN pay_cycle VARCHAR(20);
ALTER TABLE employees ADD COLUMN pay_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_routing_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN direct_deposit_active BOOLEAN;
ALTER TABLE employees ADD COLUMN pto_balance INTEGER;
ALTER TABLE employees ADD COLUMN sick_leave_balance INTEGER;
ALTER TABLE employees ADD COLUMN leave_without_pay_days INTEGER;
ALTER TABLE employees ADD COLUMN total_leaves_taken INTEGER;
ALTER TABLE employees ADD COLUMN years_of_service INTEGER;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN remote_access_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN vpn_profile_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN mfa_enrolled BOOLEAN;
ALTER TABLE employees ADD COLUMN password_last_reset_date DATE;
ALTER TABLE employees ADD COLUMN account_locked_status BOOLEAN;
ALTER TABLE employees ADD COLUMN ip_restriction_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN hobby_description TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20)