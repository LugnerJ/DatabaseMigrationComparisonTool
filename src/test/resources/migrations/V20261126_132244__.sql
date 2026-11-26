DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_salaries;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_projects;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE employee_salaries (
    salary_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    base_salary NUMERIC(12, 2),
    bonus NUMERIC(12, 2),
    tax_withholding NUMERIC(12, 2),
    effective_date DATE,
    pay_period_start DATE,
    pay_period_end DATE
);

CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER
);

CREATE TABLE company_projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    project_id INTEGER REFERENCES company_projects(project_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_details TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_salaries TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_manager;
GRANT SELECT ON company_projects TO hr_manager;
GRANT SELECT ON project_assignments TO hr_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employee_details TO data_analyst;
GRANT SELECT ON employee_salaries TO data_analyst;
GRANT SELECT ON employee_performance TO data_analyst;
GRANT SELECT ON company_projects TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Human Resources', 'Chicago', 1500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'San Francisco', 2500000.00);

INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 'Lead Engineer');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 'HR Specialist');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, '2019-11-05', 'Marketing Lead');

INSERT INTO company_projects (project_id, project_name, start_date, end_date, status) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO company_projects (project_id, project_name, start_date, end_date, status) VALUES (502, 'Internal Portal', '2023-06-01', '2024-06-01', 'Planned');

INSERT INTO employee_salaries (emp_id, base_salary, bonus, tax_withholding, effective_date) VALUES (101, 120000.00, 10000.00, 30000.00, '2023-01-01');
INSERT INTO employee_salaries (emp_id, base_salary, bonus, tax_withholding, effective_date) VALUES (102, 85000.00, 5000.00, 20000.00, '2023-01-01');
INSERT INTO employee_salaries (emp_id, base_salary, bonus, tax_withholding, effective_date) VALUES (103, 95000.00, 7000.00, 22000.00, '2023-01-01');

INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_id) VALUES (101, '2023-12-01', 5, 'Excellent technical leadership.', 999);
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_id) VALUES (102, '2023-12-01', 4, 'Very helpful and organized.', 999);
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_id) VALUES (103, '2023-12-01', 4, 'Strong marketing vision.', 999);

INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated) VALUES (101, 501, 'Architect', 40);
INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated) VALUES (103, 502, 'Strategist', 20);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_salaries ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE company_projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employee_salaries ADD COLUMN pay_frequency VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN performance_category VARCHAR(50);
ALTER TABLE company_projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employee_salaries ADD COLUMN deduction_amount NUMERIC(10, 2);
ALTER TABLE employee_performance ADD COLUMN self_assessment_text TEXT;
ALTER TABLE company_projects ADD COLUMN project_description TEXT;
ALTER TABLE project_assignments ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employee_salaries ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN final_approval_date DATE;
ALTER TABLE company_projects ADD COLUMN total_estimated_cost NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employee_details ADD COLUMN workspace_number VARCHAR(20);
ALTER TABLE employee_salaries ADD COLUMN benefits_cost NUMERIC(10, 2);
ALTER TABLE employee_performance ADD COLUMN reviewer_comments_hidden TEXT;
ALTER TABLE company_projects ADD COLUMN stakeholder_list VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);