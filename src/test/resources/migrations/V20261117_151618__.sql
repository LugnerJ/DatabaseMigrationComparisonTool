DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    established_date DATE,
    internal_code CHAR(5)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INTEGER,
    job_title VARCHAR(150),
    emergency_contact VARCHAR(255),
    office_phone VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    role_description TEXT,
    hours_allocated INTEGER,
    priority_level SMALLINT
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT ON project_assignments TO developer_user;

INSERT INTO departments (department_id, department_name, budget, location_code, established_date, internal_code) VALUES (1, 'Engineering', 500000.00, 'NYC', '2020-01-01', 'ENG01');
INSERT INTO departments (department_id, department_name, budget, location_code, established_date, internal_code) VALUES (2, 'Marketing', 250000.00, 'LAX', '2020-05-15', 'MKT01');
INSERT INTO departments (department_id, department_name, budget, location_code, established_date, internal_code) VALUES (3, 'Human Resources', 150000.00, 'CHI', '2021-02-20', 'HR001');
INSERT INTO departments (department_id, department_name, budget, location_code, established_date, internal_code) VALUES (4, 'Sales', 300000.00, 'SEA', '2019-11-10', 'SLS01');
INSERT INTO departments (department_id, department_name, budget, location_code, established_date, internal_code) VALUES (5, 'Research', 1000000.00, 'BOS', '2018-08-30', 'RES01');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, is_active, performance_score, job_title, emergency_contact, office_phone) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2021-03-01', 95000.00, 1, TRUE, 90, 'Senior Developer', 'Bob Smith', '555-0101');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, is_active, performance_score, job_title, emergency_contact, office_phone) VALUES (102, 'Charlie', 'Davis', 'charlie@company.com', '2022-04-10', 82000.00, 1, TRUE, 85, 'Developer', 'Sarah Davis', '555-0102');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, is_active, performance_score, job_title, emergency_contact, office_phone) VALUES (103, 'Eve', 'Brown', 'eve@company.com', '2023-01-15', 75000.00, 2, TRUE, 88, 'Marketing Specialist', 'Tom Brown', '555-0103');

INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, role_description, hours_allocated, priority_level) VALUES (1, 101, 'Cloud Migration', '2023-06-01', '2023-12-31', 'Lead Architect', 800, 1);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, role_description, hours_allocated, priority_level) VALUES (2, 101, 'Database Security', '2024-01-01', '2024-06-01', 'Security Consultant', 400, 2);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, role_description, hours_allocated, priority_level) VALUES (3, 102, 'Cloud Migration', '2023-06-01', '2023-12-31', 'Backend Implementation', 600, 1);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN department_access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN jira_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN account_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN routing_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN pension_fund_balance NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(255);
ALTER TABLE employees ADD COLUMN policy_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN driver_license_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN company_car_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN desk_location_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_access_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_question_1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_answer_1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_question_2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_answer_2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN audit_log_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN created_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN archive_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE employees ADD COLUMN encryption_key_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN public_key_fingerprint VARCHAR(255);
ALTER TABLE employees ADD COLUMN notification_preferences TEXT;
ALTER TABLE employees ADD COLUMN alert_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN font_size_preference INTEGER;
ALTER TABLE employees ADD COLUMN timezone VARCHAR(100);
ALTER TABLE employees ADD COLUMN country_of_residence VARCHAR(100);
ALTER TABLE employees ADD COLUMN state_of_residence VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN city_of_residence VARCHAR(100);
ALTER TABLE employees ADD COLUMN primary_language_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_language_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN awards_received TEXT;
ALTER TABLE employees ADD COLUMN disciplinary_actions TEXT;
ALTER TABLE employees ADD COLUMN termination_reason TEXT;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN rehire_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN project_history_summary TEXT;
ALTER TABLE employees ADD COLUMN performance_review_frequency VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_blog_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN personal_webpage_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employees ADD COLUMN second_emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN second_emergency_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN second_emergency_relation VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_work_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_work_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN total_project_count INTEGER;
ALTER TABLE employees ADD COLUMN average_feedback_score NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN peer_review_count INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN next_salary_review_date DATE;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN vest_date DATE;
ALTER TABLE employees ADD COLUMN retirement_date DATE;
ALTER TABLE employees ADD COLUMN company_value_alignment_score INTEGER;
ALTER TABLE employees ADD COLUMN cross_departmental_projects BOOLEAN DEFAULT FALSE