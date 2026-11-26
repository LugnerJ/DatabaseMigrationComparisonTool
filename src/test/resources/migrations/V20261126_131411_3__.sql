DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(50),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER
);

CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    phone_number VARCHAR(30)
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    role_description TEXT
);

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employee_details TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO hr_admin;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON employee_performance TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (1, 'Engineering', 'NYC-01', 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (2, 'Marketing', 'SF-02', 250000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (3, 'Sales', 'CHI-03', 300000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (101, 'Alice', 'Smith', 'alice.smith@example.com', '2020-01-15', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (102, 'Bob', 'Jones', 'bob.jones@example.com', '2021-03-22', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@example.com', '2019-11-05', 1);

INSERT INTO employee_details (detail_id, emp_id, address_line1, city, zip_code, phone_number) VALUES (1, 101, '123 Maple St', 'New York', '10001', '555-0101');
INSERT INTO employee_details (detail_id, emp_id, address_line1, city, zip_code, phone_number) VALUES (2, 102, '456 Oak Ave', 'San Francisco', '94105', '555-0102');

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments) VALUES (1, 101, '2023-06-01', 5, 'Excellent performance');
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments) VALUES (2, 102, '2023-06-01', 4, 'Strong results');

INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role_description) VALUES (1, 101, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Lead Architect');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role_description) VALUES (2, 103, 'Mobile App', '2023-02-01', '2023-09-01', 'Backend Developer');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN salary_grade INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;

UPDATE employees SET salary_grade = 5 WHERE emp_id = 101;
UPDATE employees SET salary_grade = 3 WHERE emp_id = 102;
UPDATE employees SET salary_grade = 4 WHERE emp_id = 103;

UPDATE departments SET manager_id = 101 WHERE dept_id = 1;
UPDATE departments SET manager_id = 102 WHERE dept_id = 2;

INSERT INTO departments (dept_id, dept_name, location_code, budget, manager_id) VALUES (4, 'HR', 'NYC-04', 100000.00, 103);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (104, 'Diana', 'Prince', 'diana.prince@example.com', '2022-05-10', 4, 2);

INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role_description, priority_level) VALUES (3, 104, 'Internal Training', '2023-07-01', '2023-07-15', 'Coordinator', 2);

UPDATE employee_performance SET reviewer_id = 101 WHERE performance_id = 2;
UPDATE employee_performance SET reviewer_id = 103 WHERE performance_id = 1;

UPDATE project_assignments SET priority_level = 3 WHERE project_name = 'Cloud Migration';

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (105, 'Edward', 'Norton', 'ed.norton@example.com', '2023-08-01', 3, 1);

INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role_description, priority_level) VALUES (4, 105, 'Q3 Sales Push', '2023-08-01', '2023-09-30', 'Sales Associate', 1);

UPDATE employee_details SET phone_number = '555-9999' WHERE emp_id = 103;

UPDATE departments SET budget = 600000.00 WHERE dept_id = 1;

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id) VALUES (3, 104, '2023-09-01', 4, 'Very helpful', 103);

ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN budget_allocated NUMERIC(15, 2);

UPDATE project_assignments SET budget_allocated = 50000.00 WHERE assignment_id = 1;
UPDATE project_assignments SET budget_allocated = 25000.00 WHERE assignment_id = 2;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (106, 'Fiona', 'Gallagher', 'fiona.g@example.com', '2023-09-15', 2, 2);

INSERT INTO employee_details (detail_id, emp_id, address_line1, city, zip_code, phone_number, emergency_contact_name) VALUES (3, 106, '789 Pine Rd', 'Chicago', '60601', '555-0808', 'Lip Gallagher');

UPDATE employees SET active = FALSE WHERE emp_id = 105;

INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role_description, priority_level, budget_allocated) VALUES (5, 106, 'Brand Refresh', '2023-10-01', '2024-03-31', 'Designer', 2, 15000.00);

UPDATE departments SET budget = 350000.00 WHERE dept_id = 3;

UPDATE employees SET salary_grade = 6 WHERE emp_id = 101;

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id) VALUES (4, 106, '2023-11-01', 5, 'Great energy', 102);

ALTER TABLE employee_performance ADD COLUMN feedback_score NUMERIC(5, 2);

UPDATE employee_performance SET feedback_score = 95.5 WHERE performance_id = 1;
UPDATE employee_performance SET feedback_score = 88.0 WHERE performance_id = 2;
UPDATE employee_performance SET feedback_score = 90.0 WHERE performance_id = 3;
UPDATE employee_performance SET feedback_score = 98.0 WHERE performance_id = 4;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (107, 'George', 'Costanza', 'george.c@example.com', '2023-11-20', 3, 2);

UPDATE employees SET active = FALSE WHERE emp_id = 102;

UPDATE project_assignments SET end_date = '2023-12-15' WHERE assignment_id = 3;

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id, feedback_score) VALUES (5, 107, '2023-12-01', 3, 'Average', 103, 75.0);

UPDATE departments SET budget = 400000.00 WHERE dept_id = 2;

UPDATE employees SET salary_grade = 1 WHERE emp_id = 107;

INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role_description, priority_level, budget_allocated) VALUES (6, 107, 'Sales Automation', '2023-12-01', '2024-06-01', 'Analyst', 1, 5000.00);

UPDATE employee_details SET emergency_contact_name = 'Jerry Seinfeld' WHERE emp_id = 107;

UPDATE employees SET active = TRUE WHERE emp_id = 105;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (108, 'Hannah', 'Abbott', 'hannah.a@example.com', '2023-12-10', 1, 3);

UPDATE departments SET budget = 650000.00 WHERE dept_id = 1;

UPDATE employees SET salary_grade = 4 WHERE emp_id = 108;

UPDATE project_assignments SET priority_level = 2 WHERE assignment_id = 4;

UPDATE employee_details SET phone_number = '555-1111' WHERE emp_id = 106;

UPDATE employees SET email = 'fiona.g.new@example.com' WHERE emp_id = 106;

UPDATE departments SET location_code = 'NYC-05' WHERE dept_id = 4;

UPDATE project_assignments SET role_description = 'Senior Architect' WHERE assignment_id = 1;

UPDATE employee_performance SET comments = 'Improved performance' WHERE performance_id = 5;

UPDATE employees SET active = FALSE WHERE emp_id = 104;

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id, feedback_score) VALUES (6, 108, '2023-12-20', 4, 'Promising', 101, 85.0);

UPDATE departments SET manager_id = 108 WHERE dept_id = 1;

UPDATE employees SET salary_grade = 2 WHERE emp_id = 106;

UPDATE project_assignments SET budget_allocated = 20000.00 WHERE assignment_id = 5;

UPDATE employees SET first_name = 'George' WHERE emp_id = 107;

UPDATE employee_details SET address_line1 = '999 Park Ave' WHERE emp_id = 107;

UPDATE departments SET budget = 375000.00 WHERE dept_id = 3;

UPDATE employees SET active = TRUE WHERE emp_id = 104;

UPDATE project_assignments SET end_date = '2024-01-30' WHERE assignment_id = 2;

UPDATE employees SET email = 'hannah.abbott@example.com' WHERE emp_id = 108;

UPDATE employees SET active = FALSE WHERE emp_id = 107;

INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role_description, priority_level, budget_allocated) VALUES (7, 108, 'New API Integration', '2024-01-01', '2024-06-30', 'Developer', 3, 40000.00);

UPDATE departments SET budget = 425000.00 WHERE dept_id = 2;

UPDATE employees SET salary_grade = 5 WHERE emp_id = 108;

UPDATE employee_performance SET feedback_score = 89.0 WHERE performance_id = 6;

UPDATE employees SET first_name = 'Fiona' WHERE emp_id = 106;

UPDATE employee_details SET city = 'Chicago' WHERE emp_id = 106;

UPDATE project_assignments SET role_description = 'Lead Designer' WHERE assignment_id = 5;

UPDATE employees SET active = TRUE WHERE emp_id = 107;

UPDATE departments SET budget = 380000.00 WHERE dept_id = 3;

UPDATE employees SET salary_grade = 3 WHERE emp_id = 107;

UPDATE employee_performance SET rating = 4 WHERE performance_id = 5;

UPDATE project_assignments SET priority_level = 2 WHERE assignment_id = 6;

UPDATE employee_details SET zip_code = '60602' WHERE emp_id = 107;

UPDATE employees SET email = 'george.costanza@example.com' WHERE emp_id = 107;

UPDATE departments SET location_code = 'NYC-06' WHERE dept_id = 4;

UPDATE employees SET active = FALSE WHERE emp_id = 101;

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id, feedback_score) VALUES (7, 107, '2024-01-15', 4, 'Improved', 103, 82.0);

UPDATE departments SET manager_id = 103 WHERE dept_id = 1;

UPDATE employees SET salary_grade = 7 WHERE emp_id = 108;

UPDATE project_assignments SET budget_allocated = 60000.00 WHERE assignment_id = 1;

UPDATE employees SET first_name = 'Hannah' WHERE emp_id = 108;

UPDATE employee_details SET address_line1 = '1011 Broadway' WHERE emp_id = 108;

UPDATE departments SET budget = 450000.00 WHERE dept_id = 2;

UPDATE employees SET active = TRUE WHERE emp_id = 101;

UPDATE project_assignments SET end_date = '2024-02-28' WHERE assignment_id = 7;

UPDATE employees SET email = 'hannah.a.work@example.com' WHERE emp_id = 108;

UPDATE employees SET active = FALSE WHERE emp_id = 106;

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id, feedback_score) VALUES (8, 101, '2024-02-01', 5, 'Consistent', 103, 99.0);

UPDATE departments SET manager_id = 108 WHERE dept_id = 1;

UPDATE employees SET salary_grade = 4 WHERE emp_id = 107;

UPDATE project_assignments SET budget_allocated = 22000.00 WHERE assignment_id = 5;

UPDATE employees SET first_name = 'George' WHERE emp_id = 107;

UPDATE employee_details SET city = 'New York' WHERE emp_id = 107;

UPDATE departments SET budget = 390000.00 WHERE dept_id = 3;

UPDATE employees SET active = TRUE WHERE emp_id = 106;

UPDATE project_assignments SET end_date = '2024-03-31' WHERE assignment_id = 6;

UPDATE employees SET email = 'fiona.gallagher@example.com' WHERE emp_id = 106;

UPDATE employees SET active = FALSE WHERE emp_id = 103;

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id, feedback_score) VALUES (9, 106, '2024-03-01', 5, 'Exceptional', 102, 97.0);

UPDATE departments SET manager_id = 101 WHERE dept_id = 1;

UPDATE employees SET salary_grade = 8 WHERE emp_id = 108;

UPDATE project_assignments SET budget_allocated = 70000.00 WHERE assignment_id = 1;

UPDATE employees SET first_name = 'Hannah' WHERE emp_id = 108;

UPDATE employee_details SET address_line1 = '1212 Times Sq' WHERE emp_id = 108;

UPDATE departments SET budget = 475000.00 WHERE dept_id = 2;

UPDATE employees SET active = TRUE WHERE emp_id = 103;

UPDATE project_assignments SET end_date = '2024-04-30' WHERE assignment_id = 7;

UPDATE employees SET email = 'hannah.a.official@example.com' WHERE emp_id = 108;

UPDATE employees SET active = FALSE WHERE emp_id = 105;

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id, feedback_score) VALUES (10, 103, '2024-04-01', 4, 'Solid', 101, 88.0);

UPDATE departments SET manager_id = 108 WHERE dept_id = 1;

UPDATE employees SET salary_grade = 5 WHERE emp_id = 107;

UPDATE project_assignments SET budget_allocated = 24000.00 WHERE assignment_id = 5;

UPDATE employees SET first_name = 'George' WHERE emp_id = 107;

UPDATE employee_details SET city = 'Brooklyn' WHERE emp_id = 107;

UPDATE departments SET budget = 400000.00 WHERE dept_id = 3;

UPDATE employees SET active = TRUE WHERE emp_id = 105;

UPDATE project_assignments SET end_date = '2024-05-31' WHERE assignment_id = 6;

UPDATE employees SET email = 'george.c.biz@example.com' WHERE emp_id = 107;

UPDATE employees SET active = FALSE WHERE emp_id = 108;

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id, feedback_score) VALUES (11, 105, '2024-05-01', 3, 'Average', 101, 78.0);

UPDATE departments SET manager_id = 103 WHERE dept_id = 1;

UPDATE employees SET salary_grade = 9 WHERE emp_id = 108;

UPDATE project_assignments SET budget_allocated = 80000.00 WHERE assignment_id = 1;

UPDATE employees SET first_name = 'Hannah' WHERE emp_id = 108;

UPDATE employee_details SET address_line1 = '1515 Hudson' WHERE emp_id = 108;

UPDATE departments SET budget = 500000.00 WHERE dept_id = 2;

UPDATE employees SET active = TRUE WHERE emp_id = 108;

UPDATE project_assignments SET end_date = '2024-06-30' WHERE assignment_id = 7;

UPDATE employees SET email = 'hannah.a.lead@example.com' WHERE emp_id = 108;

UPDATE employees SET active = FALSE WHERE emp_id = 102;

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id, feedback_score) VALUES (12, 108, '2024-06-01', 5, 'Outstanding', 101, 99.5);

UPDATE departments SET manager_id = 108 WHERE dept_id = 1;

UPDATE employees SET salary_grade = 6 WHERE emp_id = 107;

UPDATE project_assignments SET budget_allocated = 26000.00 WHERE assignment_id = 5;

UPDATE employees SET first_name = 'George' WHERE emp_id = 107;

UPDATE employee_details SET city = 'Queens' WHERE emp_id = 107;

UPDATE departments SET budget = 410000.00 WHERE dept_id = 3;

UPDATE employees SET active = TRUE WHERE emp_id = 102;

UPDATE project_assignments SET end_date = '2024-07-31' WHERE assignment_id = 6;

UPDATE employees SET email = 'george.c.final@example.com' WHERE emp_id = 107;

UPDATE employees SET active = FALSE WHERE emp_id = 104;

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id, feedback_score) VALUES (13, 102, '2024-07-01', 4, 'Steady', 103, 89.0);

UPDATE departments SET manager_id = 103 WHERE dept_id = 1;

UPDATE employees SET salary_grade = 10 WHERE emp_id = 108;

UPDATE project_assignments SET budget_allocated = 90000.00 WHERE assignment_id = 1;

UPDATE employees SET first_name = 'Hannah' WHERE emp_id = 108;

UPDATE employee_details SET address_line1 = '2020 West' WHERE emp_id = 108;

UPDATE departments SET budget = 525000.00 WHERE dept_id = 2;

UPDATE employees SET active = TRUE WHERE emp_id = 104;

UPDATE project_assignments SET end_date = '2024-08-31' WHERE assignment_id = 7;

UPDATE employees SET email = 'hannah.a.final@example.com' WHERE emp_id = 108;

UPDATE employees SET active = FALSE WHERE emp_id = 101;

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id, feedback_score) VALUES (14, 104, '2024-08-01', 4, 'Helpful', 108, 91.0);

UPDATE departments SET manager_id = 108 WHERE dept_id = 1;

UPDATE employees SET salary_grade = 7 WHERE emp_id = 107;

UPDATE project_assignments SET budget_allocated = 28000.00 WHERE assignment_id = 5;

UPDATE employees SET first_name = 'George' WHERE emp_id = 107;

UPDATE employee_details SET city = 'Bronx' WHERE emp_id = 107;

UPDATE departments SET budget = 420000.00 WHERE dept_id = 3;

UPDATE employees SET active = TRUE WHERE emp_id = 101;

UPDATE project_assignments SET end_date = '2024-09-30' WHERE assignment_id = 6;

UPDATE employees SET email = 'george.c.senior@example.com' WHERE emp_id = 107;

UPDATE employees SET active = FALSE WHERE emp_id = 103;

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id, feedback_score) VALUES (15, 101, '2024-09-01', 5, 'Perfect', 108, 100.0);

UPDATE departments SET manager_id = 103 WHERE dept_id = 1;

UPDATE employees SET salary_grade = 11 WHERE emp_id = 108;

UPDATE project_assignments SET budget_allocated = 100000.00 WHERE assignment_id = 1;

UPDATE employees SET first_name = 'Hannah' WHERE emp_id = 108;

UPDATE employee_details SET address_line1 = '3030 North' WHERE emp_id = 108;

UPDATE departments SET budget = 550000.00 WHERE dept_id = 2;

UPDATE employees SET active = TRUE WHERE emp_id = 103;

UPDATE project_assignments SET end_date = '2024-10-31' WHERE assignment_id = 7;

UPDATE employees SET email = 'hannah.a.exec@example.com' WHERE emp_id = 108;

UPDATE employees SET active = FALSE WHERE emp_id = 105;

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id, feedback_score) VALUES (16, 103, '2024-10-01', 4, 'Solid work', 108, 92.0);

UPDATE departments SET manager_id = 108 WHERE dept_id = 1;

UPDATE employees SET salary_grade = 8 WHERE emp_id = 107;

UPDATE project_assignments SET budget_allocated = 30000.00 WHERE assignment_id = 5;

UPDATE employees SET first_name = 'George' WHERE emp_id = 107;

UPDATE employee_details SET city = 'Staten Island' WHERE emp_id = 107;

UPDATE departments SET budget = 430000.00 WHERE dept_id = 3;

UPDATE employees SET active = TRUE WHERE emp_id = 105;

UPDATE project_assignments SET end_date = '2024-11-30' WHERE assignment_id = 6;

UPDATE employees SET email = 'george.c.exec@example.com' WHERE emp_id = 107;

UPDATE employees SET active = FALSE WHERE emp_id = 108;

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id, feedback_score) VALUES (17, 105, '2024-11-01', 4, 'Improving', 103, 85.0);

UPDATE departments SET manager_id = 103 WHERE dept_id = 1;

UPDATE employees SET salary_grade = 12 WHERE emp_id = 108;

UPDATE project_assignments SET budget_allocated = 110000.00 WHERE assignment_id = 1;

UPDATE employees SET first_name = 'Hannah' WHERE emp_id = 108;

UPDATE employee_details SET address_line1 = '4040 East' WHERE emp_id = 108;

UPDATE departments SET budget = 575000.00 WHERE dept_id = 2;

UPDATE employees SET active = TRUE WHERE emp_id = 108;

UPDATE project_assignments SET end_date = '2024-12-31' WHERE assignment_id = 7;

UPDATE employees SET email = 'hannah.a.top@example.com' WHERE emp_id = 108;

UPDATE employees SET active = FALSE WHERE emp_id = 102;

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id, feedback_score) VALUES (18, 108, '2024-12-01', 5, 'Masterful', 101, 100.0);

UPDATE departments SET manager_id = 108 WHERE dept_id = 1;

UPDATE employees SET salary_grade = 9 WHERE emp_id = 107;

UPDATE project_assignments SET budget_allocated = 32000.00 WHERE assignment_id = 5;

UPDATE employees SET first_name = 'George' WHERE emp_id = 107;

UPDATE employee_details SET city = 'Newark' WHERE emp_id = 107;

UPDATE departments SET budget = 440000.00 WHERE dept_id = 3;

UPDATE employees SET active = TRUE WHERE emp_id = 102;

UPDATE project_assignments SET end_date = '2025-01-31' WHERE assignment_id = 6;

UPDATE employees SET email = 'george.c.top@example.com' WHERE emp_id = 107;

UPDATE employees SET active = FALSE WHERE emp_id = 104;

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id, feedback_score) VALUES (19, 102, '2025-01-01', 5, 'Great', 108, 96.0);

UPDATE departments SET manager_id = 103 WHERE dept_id = 1;

UPDATE employees SET salary_grade = 13 WHERE emp_id = 108;

UPDATE project_assignments SET budget_allocated = 120000.00 WHERE assignment_id = 1;

UPDATE employees SET first_name = 'Hannah' WHERE emp_id = 108;

UPDATE employee_details SET address_line1 = '5050 South' WHERE emp_id = 108;

UPDATE departments SET budget = 600000.00 WHERE dept_id = 2;

UPDATE employees SET active = TRUE WHERE emp_id = 104;

UPDATE project_assignments SET end_date = '2025-02-28' WHERE assignment_id = 7;

UPDATE employees SET email = 'hannah.a.master@example.com' WHERE emp_id = 108;

UPDATE employees SET active = FALSE WHERE emp_id = 101;

INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id, feedback_score) VALUES (20, 104, '2025-02-01', 5, 'Excellent', 108, 98.0);

UPDATE departments SET manager_id = 108 WHERE dept_id = 1;

UPDATE employees SET salary_grade = 10 WHERE emp_id = 107;

UPDATE project_assignments SET budget_allocated = 34000.00 WHERE assignment_id = 5;

UPDATE employees SET first_name = 'George' WHERE emp_id = 107;

UPDATE employee_details SET city = 'Jersey City' WHERE emp_id = 107;

UPDATE departments SET budget = 450000.00 WHERE dept_id = 3;

UPDATE employees SET active = TRUE WHERE emp_id = 101;

UPDATE project_assignments SET end_date = '2025-03-31' WHERE assignment_id = 6;

UPDATE employees SET email = 'george.c.master@example.com' WHERE emp_id = 107;