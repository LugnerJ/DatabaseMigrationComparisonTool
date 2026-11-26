DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE company_metadata (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) NOT NULL,
    setting_value TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    base_salary NUMERIC(12, 2),
    employment_status VARCHAR(50)
);

CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    feedback TEXT,
    reviewer_name VARCHAR(150)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    utilization_percentage INTEGER
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON company_metadata TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT ALL PRIVILEGES ON TABLE company_metadata TO manager_user;
GRANT ALL PRIVILEGES ON TABLE departments TO manager_user;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_user;
GRANT ALL PRIVILEGES ON TABLE employee_performance TO manager_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_user;

INSERT INTO departments (name, office_location, budget_allocation, is_active) VALUES ('Engineering', 'Building A', 5000000.00, TRUE);
INSERT INTO departments (name, office_location, budget_allocation, is_active) VALUES ('Human Resources', 'Building B', 1200000.00, TRUE);
INSERT INTO departments (name, office_location, budget_allocation, is_active) VALUES ('Marketing', 'Building C', 2500000.00, TRUE);
INSERT INTO departments (name, office_location, budget_allocation, is_active) VALUES ('Finance', 'Building D', 1800000.00, TRUE);
INSERT INTO departments (name, office_location, budget_allocation, is_active) VALUES ('Sales', 'Building E', 3000000.00, TRUE);

INSERT INTO employees (full_name, email, hire_date, dept_id, base_salary, employment_status) VALUES ('Alice Smith', 'alice@company.com', '2020-01-15', 1, 95000.00, 'Full-time');
INSERT INTO employees (full_name, email, hire_date, dept_id, base_salary, employment_status) VALUES ('Bob Jones', 'bob@company.com', '2019-05-20', 1, 88000.00, 'Full-time');
INSERT INTO employees (full_name, email, hire_date, dept_id, base_salary, employment_status) VALUES ('Charlie Brown', 'charlie@company.com', '2021-03-10', 2, 75000.00, 'Full-time');
INSERT INTO employees (full_name, email, hire_date, dept_id, base_salary, employment_status) VALUES ('Diana Prince', 'diana@company.com', '2018-11-02', 3, 92000.00, 'Full-time');
INSERT INTO employees (full_name, email, hire_date, dept_id, base_salary, employment_status) VALUES ('Edward Norton', 'ed@company.com', '2022-07-25', 4, 85000.00, 'Part-time');

INSERT INTO employee_performance (emp_id, review_date, rating, feedback, reviewer_name) VALUES (1, '2023-01-10', 5, 'Excellent performance', 'Manager A');
INSERT INTO employee_performance (emp_id, review_date, rating, feedback, reviewer_name) VALUES (2, '2023-01-12', 4, 'Very good', 'Manager A');
INSERT INTO employee_performance (emp_id, review_date, rating, feedback, reviewer_name) VALUES (3, '2023-02-01', 3, 'Satisfactory', 'Manager B');
INSERT INTO employee_performance (emp_id, review_date, rating, feedback, reviewer_name) VALUES (4, '2023-02-15', 5, 'Outstanding', 'Manager C');
INSERT INTO employee_performance (emp_id, review_date, rating, feedback, reviewer_name) VALUES (5, '2023-03-01', 4, 'Good work', 'Manager D');

INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, utilization_percentage) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 80);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, utilization_percentage) VALUES (2, 'Security Audit', '2023-02-01', '2023-06-01', 50);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, utilization_percentage) VALUES (3, 'Internal Policy', '2023-03-01', '2023-09-01', 100);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, utilization_percentage) VALUES (4, 'Marketing Expansion', '2023-04-01', '2024-04-01', 90);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, utilization_percentage) VALUES (5, 'Budget Review', '2023-04-15', '2023-08-15', 40);

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(150);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(150);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(150);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_bio TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN has_meeting_rooms BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_software_stack TEXT;
ALTER TABLE departments ADD COLUMN yearly_growth_goal_percent NUMERIC(5,2);
ALTER TABLE departments ADD COLUMN vendor_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE project_assignments ADD COLUMN project_lead_emp_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_assignments ADD COLUMN tech_stack TEXT;
ALTER TABLE project_assignments ADD COLUMN external_client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN documentation_link TEXT;
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;