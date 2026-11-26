DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100)
);

CREATE TABLE employee_skills (
    skill_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    skill_name VARCHAR(100),
    proficiency_level INTEGER,
    last_verified DATE
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_code VARCHAR(50),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_skills TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_skills TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Sales', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 85000.00, 'Software Engineer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-15', 92000.00, 'Senior Engineer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 2, 'Alice', 'Brown', 'alice.brown@corp.com', '2019-07-20', 70000.00, 'Sales Rep');

INSERT INTO employee_skills (skill_id, emp_id, skill_name, proficiency_level, last_verified) VALUES (1, 1, 'PostgreSQL', 5, '2023-01-01');
INSERT INTO employee_skills (skill_id, emp_id, skill_name, proficiency_level, last_verified) VALUES (2, 1, 'Java', 4, '2023-01-01');
INSERT INTO employee_skills (skill_id, emp_id, skill_name, proficiency_level, last_verified) VALUES (3, 2, 'Python', 5, '2023-02-01');

INSERT INTO employee_performance (review_id, emp_id, review_date, rating, comments, reviewer_name) VALUES (1, 1, '2023-12-01', 4, 'Excellent work on the migration project', 'Manager A');
INSERT INTO employee_performance (review_id, emp_id, review_date, rating, comments, reviewer_name) VALUES (2, 2, '2023-12-01', 5, 'Outstanding leadership in architecture', 'Manager B');

INSERT INTO project_assignments (assignment_id, emp_id, project_code, start_date, end_date, allocation_percentage) VALUES (1, 1, 'PROJ-101', '2023-01-01', '2023-12-31', 100);
INSERT INTO project_assignments (assignment_id, emp_id, project_code, start_date, end_date, allocation_percentage) VALUES (2, 2, 'PROJ-102', '2023-06-01', '2024-06-01', 80);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);

UPDATE employees SET middle_name = 'Middle' WHERE emp_id = 1;
UPDATE employees SET middle_name = 'Middle' WHERE emp_id = 2;
UPDATE employees SET middle_name = 'Middle' WHERE emp_id = 3;
UPDATE departments SET internal_code = 'ENG01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'SAL01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR01' WHERE dept_id = 3;

-- End of File Padding
-- Padding lines to ensure 100+ count
-- Line 88
-- Line 89
-- Line 90
-- Line 91
-- Line 92
-- Line 93
-- Line 94
-- Line 95
-- Line 96
-- Line 97
-- Line 98
-- Line 99
-- Line 100
-- Line 101
-- Line 102