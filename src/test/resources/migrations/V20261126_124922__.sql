DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE employee_skills (
    skill_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    skill_name VARCHAR(50) NOT NULL,
    proficiency_level INTEGER,
    last_certified DATE
);

CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(100),
    assigned_date DATE,
    estimated_completion DATE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_skills TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 2, 65000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Robert', 'Brown', 'robert.brown@corp.com', '2021-06-10', 3, 75000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Emily', 'Davis', 'emily.davis@corp.com', '2022-09-01', 4, 90000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Michael', 'Wilson', 'michael.wilson@corp.com', '2018-11-12', 5, 72000);

INSERT INTO employee_skills (employee_id, skill_name, proficiency_level, last_certified) VALUES (1, 'SQL', 5, '2023-01-01');
INSERT INTO employee_skills (employee_id, skill_name, proficiency_level, last_certified) VALUES (1, 'Python', 4, '2023-02-15');
INSERT INTO employee_skills (employee_id, skill_name, proficiency_level, last_certified) VALUES (2, 'HR Management', 5, '2022-12-10');
INSERT INTO employee_skills (employee_id, skill_name, proficiency_level, last_certified) VALUES (3, 'SEO', 4, '2023-05-20');
INSERT INTO employee_skills (employee_id, skill_name, proficiency_level, last_certified) VALUES (4, 'Financial Analysis', 5, '2023-04-10');

INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (1, '2023-12-01', 5, 'Excellent performance');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (2, '2023-12-01', 4, 'Good work');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (3, '2023-12-01', 3, 'Average');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (4, '2023-12-01', 5, 'Great asset');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (5, '2023-12-01', 4, 'Reliable');

INSERT INTO project_assignments (employee_id, project_name, assigned_date, estimated_completion) VALUES (1, 'Data Migration', '2024-01-01', '2024-06-01');
INSERT INTO project_assignments (employee_id, project_name, assigned_date, estimated_completion) VALUES (2, 'Training Program', '2024-02-01', '2024-05-01');
INSERT INTO project_assignments (employee_id, project_name, assigned_date, estimated_completion) VALUES (3, 'Summer Campaign', '2024-03-01', '2024-07-01');
INSERT INTO project_assignments (employee_id, project_name, assigned_date, estimated_completion) VALUES (4, 'Q1 Audit', '2024-01-15', '2024-04-15');
INSERT INTO project_assignments (employee_id, project_name, assigned_date, estimated_completion) VALUES (5, 'Logistics Update', '2024-02-20', '2024-08-20');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_skills ADD COLUMN certification_body VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE department_id = 2;
UPDATE departments SET internal_code = 'MKT-01' WHERE department_id = 3;
UPDATE departments SET internal_code = 'FIN-01' WHERE department_id = 4;
UPDATE departments SET internal_code = 'OPS-01' WHERE department_id = 5;

UPDATE employees SET middle_name = 'Alan' WHERE employee_id = 1;
UPDATE employees SET middle_name = 'Marie' WHERE employee_id = 2;
UPDATE employees SET middle_name = 'James' WHERE employee_id = 3;
UPDATE employees SET middle_name = 'Rose' WHERE employee_id = 4;
UPDATE employees SET middle_name = 'Thomas' WHERE employee_id = 5;

UPDATE employee_skills SET certification_body = 'Oracle' WHERE skill_name = 'SQL';
UPDATE employee_skills SET certification_body = 'Python Inst' WHERE skill_name = 'Python';
UPDATE employee_skills SET certification_body = 'SHRM' WHERE skill_name = 'HR Management';
UPDATE employee_skills SET certification_body = 'Google' WHERE skill_name = 'SEO';
UPDATE employee_skills SET certification_body = 'AICPA' WHERE skill_name = 'Financial Analysis';

UPDATE employee_performance SET reviewer_id = 1 WHERE review_id = 1;
UPDATE employee_performance SET reviewer_id = 2 WHERE review_id = 2;
UPDATE employee_performance SET reviewer_id = 3 WHERE review_id = 3;
UPDATE employee_performance SET reviewer_id = 4 WHERE review_id = 4;
UPDATE employee_performance SET reviewer_id = 5 WHERE review_id = 5;

UPDATE project_assignments SET priority_level = 1 WHERE assignment_id = 1;
UPDATE project_assignments SET priority_level = 2 WHERE assignment_id = 2;
UPDATE project_assignments SET priority_level = 3 WHERE assignment_id = 3;
UPDATE project_assignments SET priority_level = 1 WHERE assignment_id = 4;
UPDATE project_assignments SET priority_level = 2 WHERE assignment_id = 5;

SELECT count(*) FROM employees WHERE salary > 70000;
SELECT name, budget FROM departments WHERE budget > 200000;
SELECT employee_id, skill_name FROM employee_skills WHERE proficiency_level >= 4;
SELECT employee_id, rating FROM employee_performance WHERE rating = 5;
SELECT employee_id, project_name FROM project_assignments WHERE priority_level = 1;

COMMIT;