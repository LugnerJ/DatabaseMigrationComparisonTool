DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_metrics;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE employee_skills (
    skill_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    skill_name VARCHAR(100) NOT NULL,
    proficiency_level INTEGER,
    certification_date DATE
);

CREATE TABLE employee_performance_metrics (
    metric_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE NOT NULL,
    performance_score INTEGER,
    feedback_notes TEXT,
    reviewer_name VARCHAR(200)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    billing_rate INTEGER
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_skills TO analyst_user;
GRANT SELECT ON employee_performance_metrics TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_skills TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance_metrics TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Sales', 'Chicago', 300000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (3, 'HR', 'San Francisco', 200000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (4, 'Marketing', 'Austin', 250000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (5, 'Legal', 'Washington', 400000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (101, 'John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 95000, 'Senior Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 2, '2019-05-20', 82000, 'Sales Lead');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (103, 'Robert', 'Brown', 'robert.brown@example.com', 1, '2021-03-10', 88000, 'DevOps Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (104, 'Emily', 'Davis', 'emily.davis@example.com', 3, '2022-08-01', 75000, 'HR Coordinator');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (105, 'Michael', 'Wilson', 'michael.wilson@example.com', 4, '2023-01-10', 70000, 'Marketing Analyst');

INSERT INTO employee_skills (skill_id, employee_id, skill_name, proficiency_level, certification_date) VALUES (1, 101, 'Java', 5, '2021-06-01');
INSERT INTO employee_skills (skill_id, employee_id, skill_name, proficiency_level, certification_date) VALUES (2, 101, 'PostgreSQL', 5, '2021-07-15');
INSERT INTO employee_skills (skill_id, employee_id, skill_name, proficiency_level, certification_date) VALUES (3, 102, 'Salesforce', 4, '2020-02-10');
INSERT INTO employee_skills (skill_id, employee_id, skill_name, proficiency_level, certification_date) VALUES (4, 103, 'AWS', 4, '2022-01-20');
INSERT INTO employee_skills (skill_id, employee_id, skill_name, proficiency_level, certification_date) VALUES (5, 104, 'Communication', 5, '2022-09-05');

INSERT INTO employee_performance_metrics (metric_id, employee_id, review_date, performance_score, feedback_notes, reviewer_name) VALUES (1, 101, '2023-12-01', 9, 'Excellent code quality', 'Alice Senior');
INSERT INTO employee_performance_metrics (metric_id, employee_id, review_date, performance_score, feedback_notes, reviewer_name) VALUES (2, 102, '2023-12-01', 8, 'Exceeded sales targets', 'Bob Manager');
INSERT INTO employee_performance_metrics (metric_id, employee_id, review_date, performance_score, feedback_notes, reviewer_name) VALUES (3, 103, '2023-12-01', 7, 'Stable infrastructure performance', 'Alice Senior');
INSERT INTO employee_performance_metrics (metric_id, employee_id, review_date, performance_score, feedback_notes, reviewer_name) VALUES (4, 104, '2023-12-01', 9, 'Great team organization', 'Charlie Director');
INSERT INTO employee_performance_metrics (metric_id, employee_id, review_date, performance_score, feedback_notes, reviewer_name) VALUES (5, 105, '2023-12-01', 6, 'Needs to work on analytics', 'Diane Lead');

INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, billing_rate) VALUES (1, 101, 'Migration V2', '2023-01-01', '2023-12-31', 150);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, billing_rate) VALUES (2, 102, 'Q4 Expansion', '2023-10-01', '2023-12-31', 120);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, billing_rate) VALUES (3, 103, 'Infrastructure Overhaul', '2023-02-01', '2024-02-01', 140);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, billing_rate) VALUES (4, 104, 'Employee Training', '2023-05-01', '2023-06-01', 100);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, billing_rate) VALUES (5, 105, 'Market Analysis', '2023-03-01', '2023-04-01', 110);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(255);