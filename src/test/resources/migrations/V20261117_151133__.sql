DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_name VARCHAR(200),
    hours_allocated INT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE employee_performance_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    review_date TIMESTAMP,
    performance_score INT,
    manager_notes TEXT,
    is_promotable BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_performance_logs TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Sales', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building A', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Marketing', 'Building C', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Operations', 'Building D', 400000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'j.doe@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', 1, '2021-03-22', 92000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Robert', 'Brown', 'r.brown@company.com', 2, '2019-06-10', 70000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'Emily', 'Davis', 'e.davis@company.com', 3, '2022-09-01', 65000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Michael', 'Wilson', 'm.wilson@company.com', 4, '2018-11-12', 78000.00);

INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, status) VALUES (101, 'Alpha', 120, '2023-01-01', 'active');
INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, status) VALUES (102, 'Alpha', 150, '2023-01-01', 'active');
INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, status) VALUES (103, 'Beta', 80, '2023-02-15', 'completed');
INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, status) VALUES (104, 'Gamma', 40, '2023-03-10', 'active');
INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, status) VALUES (105, 'Delta', 200, '2023-04-05', 'active');

INSERT INTO employee_performance_logs (emp_id, review_date, performance_score, manager_notes, is_promotable) VALUES (101, '2023-12-01', 9, 'Excellent coder.', TRUE);
INSERT INTO employee_performance_logs (emp_id, review_date, performance_score, manager_notes, is_promotable) VALUES (102, '2023-12-01', 8, 'Strong leadership.', TRUE);
INSERT INTO employee_performance_logs (emp_id, review_date, performance_score, manager_notes, is_promotable) VALUES (103, '2023-12-01', 7, 'Met expectations.', FALSE);
INSERT INTO employee_performance_logs (emp_id, review_date, performance_score, manager_notes, is_promotable) VALUES (104, '2023-12-01', 9, 'Great organization.', TRUE);
INSERT INTO employee_performance_logs (emp_id, review_date, performance_score, manager_notes, is_promotable) VALUES (105, '2023-12-01', 6, 'Needs improvement.', FALSE);

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (6, 'R&D', 'Building E', 600000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (7, 'Legal', 'Building F', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (8, 'Finance', 'Building G', 450000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (9, 'IT Support', 'Building H', 350000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (10, 'Security', 'Building I', 250000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (106, 'Sarah', 'Miller', 's.miller@company.com', 6, '2020-05-20', 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (107, 'David', 'Wilson', 'd.wilson@company.com', 7, '2021-08-15', 105000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (108, 'Laura', 'Moore', 'l.moore@company.com', 8, '2019-12-01', 88000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (109, 'Kevin', 'Taylor', 'k.taylor@company.com', 9, '2022-02-14', 60000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (110, 'Nancy', 'Anderson', 'n.anderson@company.com', 10, '2018-07-30', 75000.00);

INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, status) VALUES (106, 'Omega', 300, '2023-05-01', 'active');
INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, status) VALUES (107, 'Lambda', 150, '2023-06-01', 'active');
INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, status) VALUES (108, 'Sigma', 120, '2023-07-01', 'active');
INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, status) VALUES (109, 'Theta', 90, '2023-08-01', 'completed');
INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, status) VALUES (110, 'Phi', 50, '2023-09-01', 'active');

INSERT INTO employee_performance_logs (emp_id, review_date, performance_score, manager_notes, is_promotable) VALUES (106, '2023-12-01', 10, 'Outstanding researcher.', TRUE);
INSERT INTO employee_performance_logs (emp_id, review_date, performance_score, manager_notes, is_promotable) VALUES (107, '2023-12-01', 9, 'Excellent legal counsel.', TRUE);
INSERT INTO employee_performance_logs (emp_id, review_date, performance_score, manager_notes, is_promotable) VALUES (108, '2023-12-01', 8, 'Very reliable.', TRUE);
INSERT INTO employee_performance_logs (emp_id, review_date, performance_score, manager_notes, is_promotable) VALUES (109, '2023-12-01', 7, 'Good technical support.', FALSE);
INSERT INTO employee_performance_logs (emp_id, review_date, performance_score, manager_notes, is_promotable) VALUES (110, '2023-12-01', 8, 'Diligent guard.', TRUE);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'junior';
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE project_assignments ADD COLUMN priority INT DEFAULT 1;
ALTER TABLE employee_performance_logs ADD COLUMN reviewed_by INT;
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN DEFAULT TRUE;

UPDATE employees SET seniority_level = 'senior' WHERE salary > 90000;
UPDATE departments SET internal_code = 'DPT01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'DPT02' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'DPT03' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'DPT04' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'DPT05' WHERE dept_id = 5;
UPDATE departments SET internal_code = 'DPT06' WHERE dept_id = 6;
UPDATE departments SET internal_code = 'DPT07' WHERE dept_id = 7;
UPDATE departments SET internal_code = 'DPT08' WHERE dept_id = 8;
UPDATE departments SET internal_code = 'DPT09' WHERE dept_id = 9;
UPDATE departments SET internal_code = 'DPT10' WHERE dept_id = 10;

UPDATE project_assignments SET priority = 3 WHERE status = 'active';
UPDATE project_assignments SET priority = 1 WHERE status = 'completed';

UPDATE employee_performance_logs SET reviewed_by = 101 WHERE log_id <= 5;
UPDATE employee_performance_logs SET reviewed_by = 102 WHERE log_id > 5;

UPDATE employees SET remote_work_eligible = FALSE WHERE dept_id = 10;
UPDATE employees SET remote_work_eligible = FALSE WHERE dept_id = 5;

ALTER TABLE project_assignments ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE employee_performance_logs ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(30);

UPDATE project_assignments SET created_by_user = 'admin_system';
UPDATE departments SET active_status = TRUE;
UPDATE employees SET emergency_contact_name = 'Not Provided';
UPDATE project_assignments SET resource_type = 'human';

ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department_id INT;
ALTER TABLE project_assignments ADD COLUMN dependency_id INT;
ALTER TABLE employee_performance_logs ADD COLUMN peer_review_score INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;

UPDATE employees SET office_building_code = 'BUILD_A';
UPDATE departments SET head_of_department_id = 101 WHERE dept_id = 1;
UPDATE project_assignments SET dependency_id = 0;
UPDATE employee_performance_logs SET peer_review_score = 5;
UPDATE employees SET profile_picture_url = 'https://picsum.photos/200';

ALTER TABLE project_assignments ADD COLUMN risk_level VARCHAR(20) DEFAULT 'low';
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE employees ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE employee_performance_logs ADD COLUMN soft_skills_score INT;
ALTER TABLE project_assignments ADD COLUMN last_modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE project_assignments SET risk_level = 'medium' WHERE hours_allocated > 200;
UPDATE departments SET floor_number = 1;
UPDATE employees SET access_key_id = 'KEY_' || emp_id;
UPDATE employee_performance_logs SET soft_skills_score = 8;

ALTER TABLE employees ADD COLUMN years_of_experience INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN is_remote_capable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(10, 2);
ALTER TABLE employee_performance_logs ADD COLUMN training_recommendations TEXT;
ALTER TABLE project_assignments ADD COLUMN owner_id INT;

UPDATE employees SET years_of_experience = 5;
UPDATE departments SET is_remote_capable = TRUE;
UPDATE project_assignments SET budget_estimate = 5000.00;
UPDATE employee_performance_logs SET training_recommendations = 'None';
UPDATE project_assignments SET owner_id = 101;

ALTER TABLE employees ADD COLUMN active_directory_user VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE employee_performance_logs ADD COLUMN previous_review_id INT;
ALTER TABLE employees ADD COLUMN is_full_time BOOLEAN DEFAULT TRUE;

UPDATE employees SET active_directory_user = 'user_' || emp_id;
UPDATE departments SET region_code = 'US-E';
UPDATE project_assignments SET client_name = 'Internal';
UPDATE employees SET is_full_time = TRUE;

ALTER TABLE employees ADD COLUMN parking_spot_number INT;
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE project_assignments ADD COLUMN stakeholder_id INT;
ALTER TABLE employee_performance_logs ADD COLUMN sentiment_analysis VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);

UPDATE employees SET parking_spot_number = emp_id;
UPDATE departments SET established_date = '2023-01-01';
UPDATE project_assignments SET stakeholder_id = 102;
UPDATE employee_performance_logs SET sentiment_analysis = 'Positive';
UPDATE employees SET blood_type = 'O+';

ALTER TABLE employees ADD COLUMN certification_count INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN is_taxable BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE employee_performance_logs ADD COLUMN follow_up_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_password_change TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE employees SET certification_count = 1;
UPDATE departments SET is_taxable = FALSE;
UPDATE project_assignments SET deployment_env = 'prod';
UPDATE employee_performance_logs SET follow_up_needed = FALSE;

ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE project_assignments ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE employee_performance_logs ADD COLUMN mentor_id INT;
ALTER TABLE employees ADD COLUMN home_address TEXT;

UPDATE employees SET home_phone = '555-0100';
UPDATE departments SET parent_dept_id = 1 WHERE dept_id > 1;
UPDATE project_assignments SET version_number = 1;
UPDATE employee_performance_logs SET mentor_id = 101;
UPDATE employees SET home_address = '123 Main St';

ALTER TABLE employees ADD COLUMN travel_allowance NUMERIC(8, 2);
ALTER TABLE departments ADD COLUMN building_owner VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance_logs ADD COLUMN development_plan_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_last_four VARCHAR(4);

UPDATE employees SET travel_allowance = 500.00;
UPDATE departments SET building_owner = 'Corporate Assets';
UPDATE project_assignments SET is_confidential = FALSE;
UPDATE employee_performance_logs SET development_plan_status = 'In Progress';
UPDATE employees SET social_security_last_four = '0000';

ALTER TABLE employees ADD COLUMN internal_rank INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN security_level INT DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN sprint_count INT DEFAULT 0;
ALTER TABLE employee_performance_logs ADD COLUMN team_fit_score INT DEFAULT 5;
ALTER TABLE employees ADD COLUMN wellness_program_enrolled BOOLEAN DEFAULT TRUE;

UPDATE employees SET internal_rank = 1;
UPDATE departments SET security_level = 1;
UPDATE project_assignments SET sprint_count = 1;
UPDATE employee_performance_logs SET team_fit_score = 5;
UPDATE employees SET wellness_program_enrolled = TRUE;

ALTER TABLE employees ADD COLUMN fitness_tracker_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN energy_rating INT DEFAULT 3;
ALTER TABLE project_assignments ADD COLUMN documentation_url TEXT;
ALTER TABLE employee_performance_logs ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20) DEFAULT 'en-US';

UPDATE employees SET fitness_tracker_id = 'FT_' || emp_id;
UPDATE departments SET energy_rating = 3;
UPDATE project_assignments SET documentation_url = 'https://docs.corp.com';
UPDATE employee_performance_logs SET peer_feedback_summary = 'Satisfactory';
UPDATE employees SET preferred_language = 'en-US'