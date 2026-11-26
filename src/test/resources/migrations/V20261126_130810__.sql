DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    office_location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    dept_head VARCHAR(100),
    description TEXT
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    salary INTEGER,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    years_of_experience INTEGER,
    preferred_language VARCHAR(10),
    tax_id VARCHAR(50),
    employment_status VARCHAR(20)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    role_in_project VARCHAR(100),
    hours_allocated INTEGER,
    status VARCHAR(50),
    priority_level VARCHAR(20),
    notes TEXT,
    created_by VARCHAR(50),
    updated_at TIMESTAMP
);
CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    reviewer_id INTEGER,
    rating INTEGER,
    feedback TEXT,
    goals_met BOOLEAN,
    next_review_date DATE,
    training_required BOOLEAN,
    comments VARCHAR(500)
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;
INSERT INTO departments (dept_id, dept_name, dept_code, budget, office_location) VALUES (1, 'Engineering', 'ENG01', 500000.00, 'Building A');
INSERT INTO departments (dept_id, dept_name, dept_code, budget, office_location) VALUES (2, 'Human Resources', 'HR01', 150000.00, 'Building B');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, job_title, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 'Senior Developer', 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, job_title, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 2, 'HR Manager', 85000);
INSERT INTO project_assignments (emp_id, project_name, start_date, role_in_project, hours_allocated, status) VALUES (101, 'Cloud Migration', '2023-01-01', 'Lead', 120, 'In Progress');
INSERT INTO project_assignments (emp_id, project_name, start_date, role_in_project, hours_allocated, status) VALUES (101, 'Data Security', '2023-05-01', 'Consultant', 80, 'Planning');
INSERT INTO employee_performance (emp_id, review_date, reviewer_id, rating, feedback, goals_met) VALUES (101, '2023-12-01', 102, 5, 'Excellent performance', TRUE);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN work_email VARCHAR(150);
ALTER TABLE employees ADD COLUMN linked_in_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(150);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN routing_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE departments ADD COLUMN internal_id_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN meeting_room_capacity INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN has_kitchen BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN requires_security_clearance BOOLEAN;
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(20);
ALTER TABLE departments ADD COLUMN main_contact_email VARCHAR(150);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN external_client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN dev_environment_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN prod_environment_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN requires_qa_signoff BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_review_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN total_projects_completed INTEGER;
ALTER TABLE employee_performance ADD COLUMN attendance_rating INTEGER;
ALTER TABLE employee_performance ADD COLUMN punctuality_rating INTEGER;
ALTER TABLE employee_performance ADD COLUMN technical_skill_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN leadership_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN soft_skill_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN final_bonus_amount NUMERIC(10, 2);
ALTER TABLE employee_performance ADD COLUMN promotion_eligibility BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN department_transfer_recommendation VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN improvement_area_1 VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN improvement_area_2 VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN employee_comments_section TEXT;
ALTER TABLE employee_performance ADD COLUMN hr_notes TEXT;
ALTER TABLE employee_performance ADD COLUMN manager_notes TEXT;
ALTER TABLE employee_performance ADD COLUMN signoff_date TIMESTAMP;
ALTER TABLE employee_performance ADD COLUMN signature_verified BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN version_number INTEGER;
ALTER TABLE employee_performance ADD COLUMN is_finalized BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN archive_flag BOOLEAN;