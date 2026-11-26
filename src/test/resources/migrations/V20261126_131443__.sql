DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS analyst_user;

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES company_departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_records(employee_id),
    review_date DATE,
    technical_score INTEGER,
    soft_skills_score INTEGER,
    reviewer_name VARCHAR(100),
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_records(employee_id),
    project_name VARCHAR(200),
    start_date DATE,
    completion_target DATE,
    priority_level VARCHAR(20)
);

GRANT SELECT, INSERT, UPDATE ON company_departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employee_records TO hr_admin;
GRANT SELECT ON employee_records TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 250000.00);

INSERT INTO employee_records (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employee_records (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', '2019-05-20', 72000, 1);
INSERT INTO employee_records (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Charlie', 'Brown', 'c.brown@corp.com', '2021-08-10', 65000, 2);

INSERT INTO employee_performance (employee_id, review_date, technical_score, soft_skills_score, reviewer_name, comments) VALUES (1, '2023-12-01', 9, 8, 'Manager X', 'Excellent performance');
INSERT INTO employee_performance (employee_id, review_date, technical_score, soft_skills_score, reviewer_name, comments) VALUES (2, '2023-12-01', 7, 9, 'Manager X', 'Good team player');

INSERT INTO project_assignments (employee_id, project_name, start_date, completion_target, priority_level) VALUES (1, 'Cloud Migration', '2024-01-01', '2024-06-01', 'High');
INSERT INTO project_assignments (employee_id, project_name, start_date, completion_target, priority_level) VALUES (2, 'API Redesign', '2024-02-15', '2024-08-15', 'Medium');

ALTER TABLE employee_records ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;

-- Padding with dummy data structure logic for length
UPDATE employee_records SET salary = salary + 1000 WHERE salary < 70000;
UPDATE company_departments SET budget_allocation = budget_allocation * 1.05 WHERE department_name = 'Engineering';

-- Additional dummy rows
INSERT INTO employee_records (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('David', 'Davis', 'd.davis@corp.com', '2022-03-03', 95000, 1);
INSERT INTO employee_records (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Eve', 'Evans', 'eve.e@corp.com', '2023-01-10', 55000, 3);
INSERT INTO employee_records (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Frank', 'Foster', 'f.foster@corp.com', '2022-11-20', 58000, 3);
INSERT INTO employee_records (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Grace', 'Green', 'g.green@corp.com', '2021-04-12', 71000, 2);
INSERT INTO employee_records (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Hank', 'Hill', 'h.hill@corp.com', '2020-09-09', 76000, 1);
INSERT INTO employee_records (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Ivy', 'Irons', 'i.irons@corp.com', '2023-05-05', 62000, 3);
INSERT INTO employee_records (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Jack', 'Jones', 'j.jones@corp.com', '2022-07-22', 69000, 2);

-- Finalizing migration state
UPDATE project_assignments SET milestone_count = 5 WHERE project_name = 'Cloud Migration';
UPDATE project_assignments SET milestone_count = 3 WHERE project_name = 'API Redesign';

-- Ensuring indexes for performance
CREATE INDEX idx_emp_lastname ON employee_records(last_name);
CREATE INDEX idx_perf_empid ON employee_performance(employee_id);
CREATE INDEX idx_proj_empid ON project_assignments(employee_id);

-- End of migration script sequence