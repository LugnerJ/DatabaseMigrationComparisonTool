DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS payroll_records;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS base_employees;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE company_departments (
    department_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE base_employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES company_departments(department_id),
    salary_grade INTEGER
);

CREATE TABLE payroll_records (
    record_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES base_employees(employee_id),
    gross_pay NUMERIC(15, 2),
    tax_withheld NUMERIC(15, 2),
    net_pay NUMERIC(15, 2),
    pay_period_start DATE,
    pay_period_end DATE
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES base_employees(employee_id),
    performance_score INTEGER,
    reviewer_name VARCHAR(100),
    comments TEXT,
    review_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES base_employees(employee_id),
    project_code VARCHAR(20),
    hours_allocated INTEGER,
    start_date DATE,
    status VARCHAR(50)
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON company_departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON base_employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON payroll_records TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO hr_manager;

GRANT SELECT ON company_departments TO data_analyst;
GRANT SELECT ON base_employees TO data_analyst;
GRANT SELECT ON payroll_records TO data_analyst;
GRANT SELECT ON employee_performance TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO company_departments (department_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (department_id, dept_name, office_location, budget_allocation) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO company_departments (department_id, dept_name, office_location, budget_allocation) VALUES (3, 'Marketing', 'Building C', 250000.00);
INSERT INTO company_departments (department_id, dept_name, office_location, budget_allocation) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO company_departments (department_id, dept_name, office_location, budget_allocation) VALUES (5, 'Operations', 'Building E', 400000.00);

INSERT INTO base_employees (employee_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 5);
INSERT INTO base_employees (employee_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 2, 3);
INSERT INTO base_employees (employee_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', '2019-11-05', 1, 6);
INSERT INTO base_employees (employee_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (104, 'Diana', 'Evans', 'diana@company.com', '2022-07-10', 3, 4);
INSERT INTO base_employees (employee_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (105, 'Edward', 'Frank', 'edward@company.com', '2023-01-05', 4, 2);

INSERT INTO payroll_records (record_id, employee_id, gross_pay, tax_withheld, net_pay, pay_period_start, pay_period_end) VALUES (1, 101, 8000.00, 2000.00, 6000.00, '2023-09-01', '2023-09-30');
INSERT INTO payroll_records (record_id, employee_id, gross_pay, tax_withheld, net_pay, pay_period_start, pay_period_end) VALUES (2, 102, 5000.00, 1200.00, 3800.00, '2023-09-01', '2023-09-30');
INSERT INTO payroll_records (record_id, employee_id, gross_pay, tax_withheld, net_pay, pay_period_start, pay_period_end) VALUES (3, 103, 9000.00, 2500.00, 6500.00, '2023-09-01', '2023-09-30');
INSERT INTO payroll_records (record_id, employee_id, gross_pay, tax_withheld, net_pay, pay_period_start, pay_period_end) VALUES (4, 104, 6000.00, 1500.00, 4500.00, '2023-09-01', '2023-09-30');
INSERT INTO payroll_records (record_id, employee_id, gross_pay, tax_withheld, net_pay, pay_period_start, pay_period_end) VALUES (5, 105, 4000.00, 800.00, 3200.00, '2023-09-01', '2023-09-30');

INSERT INTO employee_performance (review_id, employee_id, performance_score, reviewer_name, comments, review_date) VALUES (1, 101, 95, 'Manager X', 'Excellent work', '2023-10-01');
INSERT INTO employee_performance (review_id, employee_id, performance_score, reviewer_name, comments, review_date) VALUES (2, 102, 88, 'Manager Y', 'Good progress', '2023-10-01');
INSERT INTO employee_performance (review_id, employee_id, performance_score, reviewer_name, comments, review_date) VALUES (3, 103, 92, 'Manager X', 'High output', '2023-10-01');
INSERT INTO employee_performance (review_id, employee_id, performance_score, reviewer_name, comments, review_date) VALUES (4, 104, 85, 'Manager Z', 'Consistent', '2023-10-01');
INSERT INTO employee_performance (review_id, employee_id, performance_score, reviewer_name, comments, review_date) VALUES (5, 105, 78, 'Manager A', 'Room for improvement', '2023-10-01');

INSERT INTO project_assignments (assignment_id, employee_id, project_code, hours_allocated, start_date, status) VALUES (1, 101, 'PROJ-001', 160, '2023-01-01', 'Active');
INSERT INTO project_assignments (assignment_id, employee_id, project_code, hours_allocated, start_date, status) VALUES (2, 102, 'PROJ-002', 120, '2023-02-01', 'Complete');
INSERT INTO project_assignments (assignment_id, employee_id, project_code, hours_allocated, start_date, status) VALUES (3, 103, 'PROJ-001', 160, '2023-01-01', 'Active');
INSERT INTO project_assignments (assignment_id, employee_id, project_code, hours_allocated, start_date, status) VALUES (4, 104, 'PROJ-003', 140, '2023-03-01', 'Active');
INSERT INTO project_assignments (assignment_id, employee_id, project_code, hours_allocated, start_date, status) VALUES (5, 105, 'PROJ-004', 100, '2023-04-01', 'Pending');

ALTER TABLE company_departments ADD COLUMN description TEXT;
ALTER TABLE base_employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE payroll_records ADD COLUMN bank_account_ref VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN manager_id INTEGER;
ALTER TABLE base_employees ADD COLUMN address_line_one VARCHAR(255);
ALTER TABLE base_employees ADD COLUMN city VARCHAR(100);
ALTER TABLE base_employees ADD COLUMN state_code VARCHAR(10);
ALTER TABLE base_employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE payroll_records ADD COLUMN payment_method VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN peer_feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN estimated_budget NUMERIC(15, 2);
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE base_employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE payroll_records ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE employee_performance ADD COLUMN training_recommendation VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE base_employees ADD COLUMN birth_date DATE;
ALTER TABLE base_employees ADD COLUMN gender_identity VARCHAR(50);
ALTER TABLE base_employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE payroll_records ADD COLUMN bonus_amount NUMERIC(15, 2);
ALTER TABLE employee_performance ADD COLUMN is_management_track BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN task_complexity_rating INTEGER;
ALTER TABLE company_departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE base_employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE base_employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE payroll_records ADD COLUMN deduction_code VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN development_plan_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN stakeholder_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE base_employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE base_employees ADD COLUMN university_name VARCHAR(100);
ALTER TABLE payroll_records ADD COLUMN pay_frequency VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE company_departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE base_employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE base_employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE payroll_records ADD COLUMN gl_account_code VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN key_achievement_one VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN target_delivery_date DATE;
ALTER TABLE company_departments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE base_employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE base_employees ADD COLUMN dietary_preferences VARCHAR(100);
ALTER TABLE payroll_records ADD COLUMN overtime_hours NUMERIC(10, 2);
ALTER TABLE employee_performance ADD COLUMN key_achievement_two VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN internal_rate_of_return NUMERIC(10, 2);
ALTER TABLE company_departments ADD COLUMN business_unit_name VARCHAR(100);
ALTER TABLE base_employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE base_employees ADD COLUMN has_security_clearance BOOLEAN;
ALTER TABLE payroll_records ADD COLUMN retirement_contribution NUMERIC(15, 2);
ALTER TABLE employee_performance ADD COLUMN mentorship_assigned_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_utilization_percent NUMERIC(5, 2)