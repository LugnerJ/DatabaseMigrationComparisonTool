DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS hr_manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    hours_allocated INTEGER,
    start_date DATE
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(100),
    quantity INTEGER,
    last_updated TIMESTAMP
);

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager_user;
GRANT SELECT, INSERT, UPDATE ON department_resources TO hr_manager_user;

INSERT INTO departments (dept_id, dept_name, budget_limit, is_active) VALUES (1, 'Engineering', 500000.00, TRUE);
INSERT INTO departments (dept_id, dept_name, budget_limit, is_active) VALUES (2, 'Human Resources', 150000.00, TRUE);
INSERT INTO departments (dept_id, dept_name, budget_limit, is_active) VALUES (3, 'Marketing', 250000.00, TRUE);

INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, hire_date, salary, status) VALUES (101, 'John', 'Doe', 1, 'john.doe@corp.com', '2020-01-15', 85000, 'Full-time');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, hire_date, salary, status) VALUES (102, 'Jane', 'Smith', 2, 'jane.smith@corp.com', '2021-03-22', 72000, 'Full-time');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, hire_date, salary, status) VALUES (103, 'Alice', 'Johnson', 1, 'alice.j@corp.com', '2019-11-05', 95000, 'Contract');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (500, 'Cloud Migration', '2023-06-01', '2024-06-01', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (501, 'HR Portal Upgrade', '2023-09-01', '2023-12-31', 2);

INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated, start_date) VALUES (101, 500, 'Lead Architect', 160, '2023-06-01');
INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated, start_date) VALUES (103, 500, 'Developer', 120, '2023-06-01');
INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated, start_date) VALUES (102, 501, 'Project Manager', 80, '2023-09-01');

INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_id) VALUES (101, '2023-12-01', 5, 'Excellent performance on cloud project.', 999);
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_id) VALUES (102, '2023-12-01', 4, 'Very good handling of HR portal.', 999);

INSERT INTO department_resources (dept_id, resource_name, quantity, last_updated) VALUES (1, 'Server Rack', 10, CURRENT_TIMESTAMP);
INSERT INTO department_resources (dept_id, resource_name, quantity, last_updated) VALUES (2, 'Office Chairs', 50, CURRENT_TIMESTAMP);
INSERT INTO department_resources (dept_id, resource_name, quantity, last_updated) VALUES (3, 'Laptops', 20, CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_recommendation TEXT;
ALTER TABLE employee_performance ADD COLUMN goal_setting_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN milestone_deadline DATE;
ALTER TABLE project_assignments ADD COLUMN resource_cost_code VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN asset_tag_prefix VARCHAR(10);
ALTER TABLE department_resources ADD COLUMN maintenance_schedule_months INTEGER;

UPDATE departments SET office_location = 'Building A, Floor 1' WHERE dept_id = 1;
UPDATE departments SET office_location = 'Building B, Floor 2' WHERE dept_id = 2;
UPDATE departments SET office_location = 'Building C, Floor 3' WHERE dept_id = 3;

UPDATE projects SET budget_estimate = 100000.00 WHERE project_id = 500;
UPDATE projects SET budget_estimate = 25000.00 WHERE project_id = 501;

UPDATE employees SET middle_name = 'Middle' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;

UPDATE employee_performance SET goal_setting_status = 'Completed' WHERE performance_id = 1;
UPDATE employee_performance SET goal_setting_status = 'Pending' WHERE performance_id = 2;

UPDATE department_resources SET asset_tag_prefix = 'ENG' WHERE dept_id = 1;
UPDATE department_resources SET asset_tag_prefix = 'HR' WHERE dept_id = 2;
UPDATE department_resources SET asset_tag_prefix = 'MKT' WHERE dept_id = 3;

UPDATE project_assignments SET milestone_deadline = '2024-01-01' WHERE assignment_id = 1;
UPDATE project_assignments SET milestone_deadline = '2023-11-01' WHERE assignment_id = 3;

ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_risk_score INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_review_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment_text TEXT;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN time_tracking_enabled BOOLEAN;
ALTER TABLE department_resources ADD COLUMN depreciation_rate NUMERIC(5, 2);
ALTER TABLE department_resources ADD COLUMN vendor_name VARCHAR(100)