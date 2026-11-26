DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS data_analyst;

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
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100)
);

CREATE TABLE employee_salaries (
    salary_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    base_salary NUMERIC(15, 2) NOT NULL,
    bonus NUMERIC(15, 2),
    effective_date DATE NOT NULL
);

CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE NOT NULL,
    rating INTEGER NOT NULL,
    reviewer_name VARCHAR(100),
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50)
);

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Human Resources', 'London', 1200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Tokyo', 2500000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2019-03-22', 'HR Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 1, '2021-06-01', 'Developer');

INSERT INTO employee_salaries (emp_id, base_salary, bonus, effective_date) VALUES (101, 120000.00, 10000.00, '2023-01-01');
INSERT INTO employee_salaries (emp_id, base_salary, bonus, effective_date) VALUES (102, 95000.00, 5000.00, '2023-01-01');
INSERT INTO employee_salaries (emp_id, base_salary, bonus, effective_date) VALUES (103, 90000.00, 2000.00, '2023-01-01');

INSERT INTO employee_performance (emp_id, review_date, rating, reviewer_name, comments) VALUES (101, '2023-12-01', 5, 'Manager A', 'Excellent performance');
INSERT INTO employee_performance (emp_id, review_date, rating, reviewer_name, comments) VALUES (102, '2023-12-01', 4, 'Manager B', 'Strong organizational skills');
INSERT INTO employee_performance (emp_id, review_date, rating, reviewer_name, comments) VALUES (103, '2023-12-01', 4, 'Manager A', 'Great progress');

INSERT INTO project_assignments (emp_id, project_name, start_date, status) VALUES (101, 'Cloud Migration', '2023-02-01', 'Active');
INSERT INTO project_assignments (emp_id, project_name, start_date, status) VALUES (103, 'API Refactoring', '2023-05-15', 'Active');

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_salaries TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO hr_admin;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON employee_salaries TO data_analyst;
GRANT SELECT ON employee_performance TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN highest_education VARCHAR(100);
ALTER TABLE employees ADD COLUMN year_of_graduation INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_office_budget NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_building_access_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE employees ADD COLUMN company_car_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN stock_options_count INTEGER;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_plan_contribution_pct NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN anniversary_gift_received BOOLEAN;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN performance_review_frequency VARCHAR(50);
ALTER TABLE employees ADD COLUMN assigned_laptop_serial VARCHAR(100);
ALTER TABLE employees ADD COLUMN assigned_phone_serial VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_level_id INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN project_lead_status BOOLEAN;
ALTER TABLE employees ADD COLUMN mentorship_status BOOLEAN;
ALTER TABLE employees ADD COLUMN volunteer_hours_recorded INTEGER;
ALTER TABLE employees ADD COLUMN professional_certification_list TEXT;
ALTER TABLE employees ADD COLUMN patent_count INTEGER;
ALTER TABLE employees ADD COLUMN publication_count INTEGER;
ALTER TABLE employees ADD COLUMN internal_wiki_contributor BOOLEAN;
ALTER TABLE employees ADD COLUMN is_on_sabbatical BOOLEAN;
ALTER TABLE employees ADD COLUMN expected_return_date DATE;
ALTER TABLE employees ADD COLUMN bio_text TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(255)