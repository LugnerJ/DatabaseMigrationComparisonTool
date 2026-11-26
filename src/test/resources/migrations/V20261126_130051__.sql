DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    status VARCHAR(20) DEFAULT 'pending'
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES tasks(task_id),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Sales', 'London', 300000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Berlin', 150000);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 95000, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1, 85000, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (103, 'Robert', 'Brown', 'robert.brown@corp.com', '2019-06-10', 2, 70000, 'Sales Rep');

INSERT INTO tasks (task_id, task_name, description, priority, assigned_to, due_date, status) VALUES (1001, 'Database Migration', 'Migrate production database', 3, 101, '2024-12-01', 'in-progress');
INSERT INTO tasks (task_id, task_name, description, priority, assigned_to, due_date, status) VALUES (1002, 'Client Presentation', 'Prepare deck for quarterly review', 2, 103, '2024-11-20', 'pending');
INSERT INTO tasks (task_id, task_name, description, priority, assigned_to, due_date, status) VALUES (1003, 'Refactor Auth Module', 'Improve security of login', 3, 102, '2024-12-15', 'pending');

INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated, start_date, end_date) VALUES (5001, 101, 1001, 40, '2024-10-01', '2024-12-01');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated, start_date, end_date) VALUES (5002, 103, 1002, 20, '2024-11-01', '2024-11-20');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated, start_date, end_date) VALUES (5003, 102, 1003, 60, '2024-10-15', '2024-12-15');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER DEFAULT 3;
ALTER TABLE employees ADD COLUMN base_hours_per_week INTEGER DEFAULT 40;
ALTER TABLE employees ADD COLUMN remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(30);
ALTER TABLE employees ADD COLUMN dietary_restriction VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_laptop VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN sick_leave_days_accrued INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN tax_id_masked VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN bonus_target_percentage INTEGER;
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size NUMERIC(3,1);
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN favorite_snack VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_permit_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN alarm_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN building_access_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN union_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_web_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(150);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(150);
ALTER TABLE employees ADD COLUMN industry_experience_years INTEGER;
ALTER TABLE employees ADD COLUMN mentor_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN team_lead_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN gl_account_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN payroll_frequency VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_masked VARCHAR(20);
ALTER TABLE employees ADD COLUMN routing_number_masked VARCHAR(20);
ALTER TABLE employees ADD COLUMN beneficiary_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN beneficiary_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN vision_correction BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN hearing_aid_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN requires_accessible_workspace BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN parking_priority_level INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN company_car_issued BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN car_license_plate VARCHAR(15);
ALTER TABLE employees ADD COLUMN mileage_reimbursement_rate NUMERIC(4,2);
ALTER TABLE employees ADD COLUMN cell_phone_stipend_amount NUMERIC(6,2);
ALTER TABLE employees ADD COLUMN home_internet_stipend_amount NUMERIC(6,2);
ALTER TABLE employees ADD COLUMN travel_allowance_max NUMERIC(8,2);
ALTER TABLE employees ADD COLUMN credit_card_limit NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN security_level_access INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN system_role_id INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN training_completed_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN resignation_date DATE;
ALTER TABLE employees ADD COLUMN termination_reason VARCHAR(255);
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN exit_interview_conducted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN assets_returned_date DATE;
ALTER TABLE employees ADD COLUMN intellectual_property_signed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN non_compete_signed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN ip_assignment_signed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN data_privacy_agreement_signed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN ethics_policy_signed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN remote_work_agreement_signed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN employee_handbook_received BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN harassment_training_date DATE;
ALTER TABLE employees ADD COLUMN cyber_security_training_date DATE;
ALTER TABLE employees ADD COLUMN safety_training_date DATE;
ALTER TABLE employees ADD COLUMN annual_compliance_date DATE;
ALTER TABLE employees ADD COLUMN feedback_score_avg NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN peer_review_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN employee_of_the_month_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN comments TEXT;
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN restricted_access_level INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN primary_workspace_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_workspace_room VARCHAR(20)