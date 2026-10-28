DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS timesheets;
DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS jobs;
DROP TABLE IF EXISTS department_locations;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS report_analyst;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;

CREATE USER report_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00 CHECK (budget >= 0.00),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_locations (
    loc_id SERIAL PRIMARY KEY,
    dept_id INTEGER NOT NULL REFERENCES departments(dept_id),
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100),
    country VARCHAR(100) NOT NULL,
    is_headquarters BOOLEAN DEFAULT FALSE
);

CREATE TABLE jobs (
    job_id SERIAL PRIMARY KEY,
    job_title VARCHAR(100) NOT NULL UNIQUE,
    min_salary NUMERIC(12, 2) NOT NULL CHECK (min_salary >= 0.00),
    max_salary NUMERIC(12, 2) NOT NULL CHECK (max_salary >= min_salary)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_id INTEGER NOT NULL REFERENCES jobs(job_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'Active' CHECK (status IN ('Active', 'On Leave', 'Terminated'))
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) CHECK (budget >= 0.00),
    status VARCHAR(50) DEFAULT 'Planned' CHECK (status IN ('Planned', 'In Progress', 'Completed', 'On Hold', 'Cancelled'))
);

CREATE TABLE employee_projects (
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_in_project VARCHAR(100),
    hours_allocated INTEGER CHECK (hours_allocated > 0),
    PRIMARY KEY (emp_id, project_id)
);

CREATE TABLE salary_history (
    salary_id SERIAL PRIMARY KEY,
    emp_id INTEGER NOT NULL REFERENCES employees(emp_id),
    salary_amount NUMERIC(12, 2) NOT NULL CHECK (salary_amount > 0.00),
    start_date DATE NOT NULL,
    end_date DATE,
    change_reason VARCHAR(255)
);

CREATE TABLE timesheets (
    timesheet_id SERIAL PRIMARY KEY,
    emp_id INTEGER NOT NULL REFERENCES employees(emp_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    work_date DATE NOT NULL,
    hours_worked NUMERIC(4, 2) NOT NULL CHECK (hours_worked > 0.00 AND hours_worked <= 24.00),
    description TEXT
);

CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    emp_id INTEGER NOT NULL REFERENCES employees(emp_id),
    reviewer_id INTEGER NOT NULL REFERENCES employees(emp_id),
    review_date DATE NOT NULL,
    score INTEGER NOT NULL CHECK (score >= 1 AND score <= 5),
    comments TEXT
);

ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'Medium';
ALTER TABLE timesheets ADD COLUMN billing_rate NUMERIC(10, 2) DEFAULT 0.00;

INSERT INTO departments (dept_name, budget) VALUES 
('Executive', 1000000.00 * (1.00 + 0.15)),
('Research and Development', (500000.00 * 2.5) - 150000.00),
('Sales and Marketing', 300000.00 + (25000.00 * 4)),
('Human Resources', 150000.00 + (10000.00 * 2.5)),
('Customer Success', 200000.00 - (5000.00 * 3));

INSERT INTO department_locations (dept_id, city, state, country, is_headquarters) VALUES 
((SELECT dept_id FROM departments WHERE dept_name = 'Executive'), 'San Francisco', 'California', 'USA', TRUE),
((SELECT dept_id FROM departments WHERE dept_name = 'Research and Development'), 'Boston', 'Massachusetts', 'USA', FALSE),
((SELECT dept_id FROM departments WHERE dept_name = 'Sales and Marketing'), 'New York', 'New York', 'USA', FALSE),
((SELECT dept_id FROM departments WHERE dept_name = 'Human Resources'), 'Austin', 'Texas', 'USA', FALSE),
((SELECT dept_id FROM departments WHERE dept_name = 'Customer Success'), 'Chicago', 'Illinois', 'USA', FALSE);

INSERT INTO jobs (job_title, min_salary, max_salary) VALUES 
('Chief Executive Officer', 200000.00, 500000.00),
('Principal Software Architect', 140000.00, 250000.00),
('Senior Software Engineer', 100000.00, 180000.00),
('Software Engineer II', 80000.00, 130000.00),
('Director of Sales', 110000.00, 200000.00),
('HR Director', 90000.00, 160000.00),
('Customer Success Manager', 60000.00, 110000.00);

INSERT INTO employees (first_name, last_name, email, phone, hire_date, job_id, dept_id, manager_id, status) VALUES 
('Alice', 'Smith', 'alice.smith@enterprise.com', '555-0101', '2018-01-15', (SELECT job_id FROM jobs WHERE job_title = 'Chief Executive Officer'), (SELECT dept_id FROM departments WHERE dept_name = 'Executive'), NULL, 'Active'),
('Bob', 'Jones', 'bob.jones@enterprise.com', '555-0102', '2019-03-12', (SELECT job_id FROM jobs WHERE job_title = 'Principal Software Architect'), (SELECT dept_id FROM departments WHERE dept_name = 'Research and Development'), (SELECT emp_id FROM employees WHERE email = 'alice.smith@enterprise.com'), 'Active'),
('Charlie', 'Brown', 'charlie.brown@enterprise.com', '555-0103', '2020-06-01', (SELECT job_id FROM jobs WHERE job_title = 'Senior Software Engineer'), (SELECT dept_id FROM departments WHERE dept_name = 'Research and Development'), (SELECT emp_id FROM employees WHERE email = 'bob.jones@enterprise.com'), 'Active'),
('Diana', 'Prince', 'diana.prince@enterprise.com', '555-0104', '2021-09-15', (SELECT job_id FROM jobs WHERE job_title = 'Software Engineer II'), (SELECT dept_id FROM departments WHERE dept_name = 'Research and Development'), (SELECT emp_id FROM employees WHERE email = 'bob.jones@enterprise.com'), 'Active'),
('Edward', 'Nygma', 'edward.nygma@enterprise.com', '555-0105', '2018-11-01', (SELECT job_id FROM jobs WHERE job_title = 'Director of Sales'), (SELECT dept_id FROM departments WHERE dept_name = 'Sales and Marketing'), (SELECT emp_id FROM employees WHERE email = 'alice.smith@enterprise.com'), 'Active'),
('Fiona', 'Gallagher', 'fiona.gallagher@enterprise.com', '555-0106', '2020-02-14', (SELECT job_id FROM jobs WHERE job_title = 'HR Director'), (SELECT dept_id FROM departments WHERE dept_name = 'Human Resources'), (SELECT emp_id FROM employees WHERE email = 'alice.smith@enterprise.com'), 'Active'),
('George', 'Costanza', 'george.costanza@enterprise.com', '555-0107', '2022-01-10', (SELECT job_id FROM jobs WHERE job_title = 'Customer Success Manager'), (SELECT dept_id FROM departments WHERE dept_name = 'Customer Success'), (SELECT emp_id FROM employees WHERE email = 'alice.smith@enterprise.com'), 'Active');

INSERT INTO projects (project_name, description, start_date, end_date, budget, status) VALUES 
('Project Alpha', 'Next generation core cloud architecture deployment', '2023-01-01', ('2023-01-01'::date + INTERVAL '12 months')::date, 250000.00 * (1.00 + 0.10), 'In Progress'),
('Project Beta', 'Global marketing overhaul strategy', '2023-03-15', ('2023-03-15'::date + INTERVAL '6 months')::date, 100000.00 * (1.50 - 0.20), 'Completed'),
('Project Gamma', 'Legacy systems data migration and modernization pipeline', '2023-06-01', NULL, (150000.00 + 50000.00) * 1.05, 'In Progress'),
('Project Delta', 'Automated employee engagement platform integration', '2023-11-01', ('2023-11-01'::date + INTERVAL '3 months')::date, 50000.00 / 1.25, 'Planned');

INSERT INTO employee_projects (emp_id, project_id, role_in_project, hours_allocated) VALUES 
((SELECT emp_id FROM employees WHERE email = 'bob.jones@enterprise.com'), (SELECT project_id FROM projects WHERE project_name = 'Project Alpha'), 'Technical Sponsor', 40 + (10 * 2)),
((SELECT emp_id FROM employees WHERE email = 'charlie.brown@enterprise.com'), (SELECT project_id FROM projects WHERE project_name = 'Project Alpha'), 'Lead Developer', 120 / 3 * 2),
((SELECT emp_id FROM employees WHERE email = 'diana.prince@enterprise.com'), (SELECT project_id FROM projects WHERE project_name = 'Project Alpha'), 'Backend Developer', 80 + 20),
((SELECT emp_id FROM employees WHERE email = 'edward.nygma@enterprise.com'), (SELECT project_id FROM projects WHERE project_name = 'Project Beta'), 'Marketing Coordinator', 150 - 50),
((SELECT emp_id FROM employees WHERE email = 'charlie.brown@enterprise.com'), (SELECT project_id FROM projects WHERE project_name = 'Project Gamma'), 'Consultant Architect', 30 * 2),
((SELECT emp_id FROM employees WHERE email = 'fiona.gallagher@enterprise.com'), (SELECT project_id FROM projects WHERE project_name = 'Project Delta'), 'HR Specialist Liaison', 50 + 5);

INSERT INTO salary_history (emp_id, salary_amount, start_date, end_date, change_reason) VALUES 
((SELECT emp_id FROM employees WHERE email = 'alice.smith@enterprise.com'), 350000.00, '2018-01-15', NULL, 'Initial Hiring Package'),
((SELECT emp_id FROM employees WHERE email = 'bob.jones@enterprise.com'), 180000.00, '2019-03-12', '2021-03-12', 'Initial hiring setup'),
((SELECT emp_id FROM employees WHERE email = 'bob.jones@enterprise.com'), 180000.00 * 1.10, '2021-03-13', NULL, 'Performance-based annual increase'),
((SELECT emp_id FROM employees WHERE email = 'charlie.brown@enterprise.com'), 120000.00, '2020-06-01', '2022-06-01', 'Initial hiring setup'),
((SELECT emp_id FROM employees WHERE email = 'charlie.brown@enterprise.com'), 120000.00 * (1.00 + 0.12), '2022-06-02', NULL, 'Mid-level promotion adjustment'),
((SELECT emp_id FROM employees WHERE email = 'diana.prince@enterprise.com'), 95000.00, '2021-09-15', NULL, 'Initial Hiring Package'),
((SELECT emp_id FROM employees WHERE email = 'edward.nygma@enterprise.com'), 130000.00, '2018-11-01', NULL, 'Initial Hiring Package'),
((SELECT emp_id FROM employees WHERE email = 'fiona.gallagher@enterprise.com'), 105000.00, '2020-02-14', NULL, 'Initial Hiring Package'),
((SELECT emp_id FROM employees WHERE email = 'george.costanza@enterprise.com'), 75000.00, '2022-01-10', NULL, 'Initial Hiring Package');

INSERT INTO timesheets (emp_id, project_id, work_date, hours_worked, description, billing_rate) VALUES 
((SELECT emp_id FROM employees WHERE email = 'charlie.brown@enterprise.com'), (SELECT project_id FROM projects WHERE project_name = 'Project Alpha'), '2023-05-15', 8.00, 'Refactoring primary database pooling systems', 125.00 * (1.00 + 0.05)),
((SELECT emp_id FROM employees WHERE email = 'charlie.brown@enterprise.com'), (SELECT project_id FROM projects WHERE project_name = 'Project Alpha'), '2023-05-16', 7.50, 'Deploying container configurations to staging', 125.00 * (1.00 + 0.05)),
((SELECT emp_id FROM employees WHERE email = 'diana.prince@enterprise.com'), (SELECT project_id FROM projects WHERE project_name = 'Project Alpha'), '2023-05-15', 6.00 + 2.00, 'Developing REST endpoints for client reporting module', 90.00),
((SELECT emp_id FROM employees WHERE email = 'diana.prince@enterprise.com'), (SELECT project_id FROM projects WHERE project_name = 'Project Alpha'), '2023-05-16', (18.00 / 2.00) - 1.00, 'Fixing integration test suites and performance issues', 90.00),
((SELECT emp_id FROM employees WHERE email = 'edward.nygma@enterprise.com'), (SELECT project_id FROM projects WHERE project_name = 'Project Beta'), '2023-04-10', 5.50 * 1.5, 'Designing collateral and assets for campaign launch', 75.00);

INSERT INTO performance_reviews (emp_id, reviewer_id, review_date, score, comments) VALUES 
((SELECT emp_id FROM employees WHERE email = 'bob.jones@enterprise.com'), (SELECT emp_id FROM employees WHERE email = 'alice.smith@enterprise.com'), '2023-12-15', 5, 'Exceptional structural leadership over infrastructure redesign programs'),
((SELECT emp_id FROM employees WHERE email = 'charlie.brown@enterprise.com'), (SELECT emp_id FROM employees WHERE email = 'bob.jones@enterprise.com'), '2023-12-14', 4, 'Very dependable developer with high technical standards and consistent velocity'),
((SELECT emp_id FROM employees WHERE email = 'diana.prince@enterprise.com'), (SELECT emp_id FROM employees WHERE email = 'bob.jones@enterprise.com'), '2023-12-14', 4, 'Continues to grow rapidly and shows excellent collaborative skill in diverse teams');

UPDATE departments SET budget = budget * (1.05 + 0.02) WHERE dept_id IN (SELECT dept_id FROM departments WHERE budget < 500000.00);
UPDATE projects SET budget = budget + (SELECT COALESCE(SUM(hours_worked * billing_rate), 0.00) FROM timesheets WHERE timesheets.project_id = projects.project_id) WHERE status = 'In Progress';
UPDATE employees SET notes = 'Completed annual review cycle successfully' WHERE emp_id IN (SELECT DISTINCT emp_id FROM performance_reviews WHERE score >= 4);

REVOKE ALL ON SCHEMA public FROM public;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;

GRANT USAGE ON SCHEMA public TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE salary_history TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE performance_reviews TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE jobs TO hr_manager;
GRANT SELECT ON TABLE timesheets TO hr_manager;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO hr_manager;

GRANT USAGE ON SCHEMA public TO report_analyst;
GRANT SELECT ON TABLE employees TO report_analyst;
GRANT SELECT ON TABLE jobs TO report_analyst;
GRANT SELECT ON TABLE departments TO report_analyst;
GRANT SELECT ON TABLE department_locations TO report_analyst;
GRANT SELECT ON TABLE projects TO report_analyst;
GRANT SELECT ON TABLE employee_projects TO report_analyst;
GRANT SELECT ON TABLE timesheets TO report_analyst;
GRANT SELECT ON TABLE salary_history TO report_analyst;

GRANT USAGE ON SCHEMA public TO project_lead;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_projects TO project_lead;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE timesheets TO project_lead;
GRANT SELECT ON TABLE employees TO project_lead;
GRANT SELECT ON TABLE departments TO project_lead;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE timesheets_timesheet_id_seq TO project_lead;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE projects_project_id_seq TO project_lead;