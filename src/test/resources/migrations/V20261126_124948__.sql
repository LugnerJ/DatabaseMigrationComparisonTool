DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_metrics;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code CHAR(5)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status_code CHAR(1)
);

CREATE TABLE employee_performance_metrics (
    metric_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    is_reviewed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocated_hours INTEGER
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_performance_metrics TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance_metrics TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

INSERT INTO departments (department_name, budget, location_code) VALUES ('Engineering', 500000.00, 'NYC01');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Human Resources', 150000.00, 'LON02');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Marketing', 250000.00, 'BER03');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Sales', 300000.00, 'PAR04');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Product', 400000.00, 'TOK05');

INSERT INTO employees (first_name, last_name, email, department_id, salary, status_code) VALUES ('Alice', 'Smith', 'alice.smith@example.com', 1, 95000, 'A');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status_code) VALUES ('Bob', 'Jones', 'bob.jones@example.com', 1, 85000, 'A');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status_code) VALUES ('Charlie', 'Brown', 'charlie.brown@example.com', 2, 70000, 'A');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status_code) VALUES ('David', 'Wilson', 'david.wilson@example.com', 3, 75000, 'A');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status_code) VALUES ('Eve', 'Davis', 'eve.davis@example.com', 4, 80000, 'A');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status_code) VALUES ('Frank', 'Miller', 'frank.miller@example.com', 5, 90000, 'A');

INSERT INTO employee_performance_metrics (employee_id, review_date, rating, comments) VALUES (1, '2023-01-15', 5, 'Exceptional performance in Q1');
INSERT INTO employee_performance_metrics (employee_id, review_date, rating, comments) VALUES (2, '2023-01-15', 4, 'Strong contributions to the backend codebase');
INSERT INTO employee_performance_metrics (employee_id, review_date, rating, comments) VALUES (3, '2023-02-10', 3, 'Steady performance');
INSERT INTO employee_performance_metrics (employee_id, review_date, rating, comments) VALUES (4, '2023-02-15', 4, 'Creative campaigns launched');
INSERT INTO employee_performance_metrics (employee_id, review_date, rating, comments) VALUES (5, '2023-03-01', 5, 'Exceeded sales targets');
INSERT INTO employee_performance_metrics (employee_id, review_date, rating, comments) VALUES (6, '2023-03-05', 4, 'Product roadmap on track');

INSERT INTO project_assignments (employee_id, project_name, start_date, allocated_hours) VALUES (1, 'Cloud Migration', '2023-04-01', 120);
INSERT INTO project_assignments (employee_id, project_name, start_date, allocated_hours) VALUES (2, 'API Refactoring', '2023-04-01', 100);
INSERT INTO project_assignments (employee_id, project_name, start_date, allocated_hours) VALUES (3, 'HR Policy Update', '2023-05-01', 40);
INSERT INTO project_assignments (employee_id, project_name, start_date, allocated_hours) VALUES (4, 'Summer Campaign', '2023-05-15', 80);
INSERT INTO project_assignments (employee_id, project_name, start_date, allocated_hours) VALUES (5, 'Q3 Pipeline Strategy', '2023-06-01', 60);
INSERT INTO project_assignments (employee_id, project_name, start_date, allocated_hours) VALUES (6, 'App Redesign', '2023-06-15', 150);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employee_performance_metrics ADD COLUMN reviewer_id INTEGER;

UPDATE employees SET middle_name = 'Ann' WHERE first_name = 'Alice';
UPDATE employees SET middle_name = 'Lee' WHERE first_name = 'Bob';
UPDATE departments SET floor_level = 1 WHERE department_name = 'Engineering';
UPDATE departments SET floor_level = 2 WHERE department_name = 'Human Resources';
UPDATE departments SET floor_level = 3 WHERE department_name = 'Marketing';
UPDATE departments SET floor_level = 4 WHERE department_name = 'Sales';
UPDATE departments SET floor_level = 5 WHERE department_name = 'Product';

UPDATE project_assignments SET priority_level = 1 WHERE project_name = 'Cloud Migration';
UPDATE project_assignments SET priority_level = 2 WHERE project_name = 'API Refactoring';
UPDATE project_assignments SET priority_level = 3 WHERE project_name = 'HR Policy Update';
UPDATE project_assignments SET priority_level = 2 WHERE project_name = 'Summer Campaign';
UPDATE project_assignments SET priority_level = 1 WHERE project_name = 'Q3 Pipeline Strategy';
UPDATE project_assignments SET priority_level = 1 WHERE project_name = 'App Redesign';

UPDATE project_assignments SET phase_name = 'Development' WHERE priority_level = 1;
UPDATE project_assignments SET phase_name = 'Planning' WHERE priority_level = 2;
UPDATE project_assignments SET phase_name = 'Maintenance' WHERE priority_level = 3;

UPDATE employee_performance_metrics SET reviewer_id = 1 WHERE rating = 5;
UPDATE employee_performance_metrics SET reviewer_id = 2 WHERE rating = 4;
UPDATE employee_performance_metrics SET reviewer_id = 6 WHERE rating = 3;

INSERT INTO departments (department_name, budget, location_code, floor_level) VALUES ('Finance', 200000.00, 'LON05', 6);
INSERT INTO departments (department_name, budget, location_code, floor_level) VALUES ('Legal', 100000.00, 'NYC02', 7);
INSERT INTO departments (department_name, budget, location_code, floor_level) VALUES ('Operations', 250000.00, 'BER05', 8);
INSERT INTO departments (department_name, budget, location_code, floor_level) VALUES ('IT Support', 150000.00, 'TOK08', 9);
INSERT INTO departments (department_name, budget, location_code, floor_level) VALUES ('Security', 300000.00, 'PAR09', 10);

INSERT INTO employees (first_name, last_name, email, department_id, salary, status_code) VALUES ('George', 'White', 'george.white@example.com', 6, 85000, 'A');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status_code) VALUES ('Helen', 'Green', 'helen.green@example.com', 7, 95000, 'A');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status_code) VALUES ('Ian', 'Black', 'ian.black@example.com', 8, 75000, 'A');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status_code) VALUES ('Jack', 'Blue', 'jack.blue@example.com', 9, 80000, 'A');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status_code) VALUES ('Karen', 'Red', 'karen.red@example.com', 10, 90000, 'A');

INSERT INTO project_assignments (employee_id, project_name, start_date, allocated_hours, priority_level, phase_name) VALUES (7, 'Audit 2023', '2023-07-01', 200, 1, 'Planning');
INSERT INTO project_assignments (employee_id, project_name, start_date, allocated_hours, priority_level, phase_name) VALUES (8, 'Contract Review', '2023-07-15', 100, 2, 'Research');
INSERT INTO project_assignments (employee_id, project_name, start_date, allocated_hours, priority_level, phase_name) VALUES (9, 'Logistics Optimization', '2023-08-01', 120, 1, 'Development');
INSERT INTO project_assignments (employee_id, project_name, start_date, allocated_hours, priority_level, phase_name) VALUES (10, 'Network Upgrade', '2023-08-15', 80, 2, 'Testing');
INSERT INTO project_assignments (employee_id, project_name, start_date, allocated_hours, priority_level, phase_name) VALUES (11, 'Security Audit', '2023-09-01', 150, 1, 'Evaluation');

INSERT INTO employee_performance_metrics (employee_id, review_date, rating, comments, reviewer_id) VALUES (7, '2023-09-01', 4, 'Good analytical skills', 5);
INSERT INTO employee_performance_metrics (employee_id, review_date, rating, comments, reviewer_id) VALUES (8, '2023-09-05', 5, 'Excellent legal oversight', 6);
INSERT INTO employee_performance_metrics (employee_id, review_date, rating, comments, reviewer_id) VALUES (9, '2023-09-10', 4, 'Strong process management', 5);
INSERT INTO employee_performance_metrics (employee_id, review_date, rating, comments, reviewer_id) VALUES (10, '2023-09-15', 3, 'Solid technical contribution', 6);
INSERT INTO employee_performance_metrics (employee_id, review_date, rating, comments, reviewer_id) VALUES (11, '2023-09-20', 5, 'Highly detailed documentation', 5);

ALTER TABLE employees ALTER COLUMN status_code SET DEFAULT 'A';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE employee_performance_metrics ALTER COLUMN review_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ALTER COLUMN priority_level SET DEFAULT 3;