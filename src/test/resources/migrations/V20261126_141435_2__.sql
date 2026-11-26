DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS hr_manager;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    email VARCHAR(100)
);

CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(100),
    acquisition_date DATE,
    status VARCHAR(50)
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_period VARCHAR(20),
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN
);

CREATE ROLE hr_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT ON department_resources TO analyst_role;
GRANT SELECT ON employee_performance TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Human Resources', 'Building B', 200000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (3, 'Marketing', 'Building C', 350000.00);

INSERT INTO employees (employee_id, first_name, last_name, department_id, hire_date, salary, email) VALUES (101, 'John', 'Doe', 1, '2020-01-15', 85000, 'john.doe@corp.com');
INSERT INTO employees (employee_id, first_name, last_name, department_id, hire_date, salary, email) VALUES (102, 'Jane', 'Smith', 1, '2021-03-22', 92000, 'jane.smith@corp.com');
INSERT INTO employees (employee_id, first_name, last_name, department_id, hire_date, salary, email) VALUES (103, 'Robert', 'Brown', 2, '2019-11-05', 70000, 'robert.brown@corp.com');
INSERT INTO employees (employee_id, first_name, last_name, department_id, hire_date, salary, email) VALUES (104, 'Emily', 'Davis', 3, '2022-07-19', 75000, 'emily.davis@corp.com');
INSERT INTO employees (employee_id, first_name, last_name, department_id, hire_date, salary, email) VALUES (105, 'Michael', 'Wilson', 1, '2023-01-10', 88000, 'michael.wilson@corp.com');

INSERT INTO employee_performance (performance_id, employee_id, review_period, rating, comments) VALUES (1, 101, 'Q1-2023', 5, 'Exemplary work.');
INSERT INTO employee_performance (performance_id, employee_id, review_period, rating, comments) VALUES (2, 102, 'Q1-2023', 4, 'Very strong performance.');
INSERT INTO employee_performance (performance_id, employee_id, review_period, rating, comments) VALUES (3, 103, 'Q1-2023', 5, 'Consistently reliable.');
INSERT INTO employee_performance (performance_id, employee_id, review_period, rating, comments) VALUES (4, 104, 'Q1-2023', 3, 'Meeting expectations.');
INSERT INTO employee_performance (performance_id, employee_id, review_period, rating, comments) VALUES (5, 105, 'Q1-2023', 4, 'Great potential.');

INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, is_active) VALUES (1, 101, 'Cloud Migration', '2023-02-01', '2023-12-31', TRUE);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, is_active) VALUES (2, 102, 'Security Audit', '2023-03-01', '2023-09-30', TRUE);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, is_active) VALUES (3, 103, 'Hiring Drive', '2023-01-01', '2023-06-30', FALSE);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, is_active) VALUES (4, 104, 'Campaign Launch', '2023-04-01', '2023-08-01', TRUE);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, is_active) VALUES (5, 105, 'Database Refactor', '2023-05-01', '2023-11-01', TRUE);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(15);

UPDATE employees SET seniority_level = 'Senior', remote_worker = TRUE, phone_number = '555-0101', emergency_contact_name = 'Alice Doe', emergency_contact_phone = '555-0202' WHERE employee_id = 101;
UPDATE employees SET seniority_level = 'Senior', remote_worker = FALSE, phone_number = '555-0102', emergency_contact_name = 'Bob Smith', emergency_contact_phone = '555-0203' WHERE employee_id = 102;
UPDATE employees SET seniority_level = 'Mid', remote_worker = TRUE, phone_number = '555-0103', emergency_contact_name = 'Charlie Brown', emergency_contact_phone = '555-0204' WHERE employee_id = 103;
UPDATE employees SET seniority_level = 'Junior', remote_worker = FALSE, phone_number = '555-0104', emergency_contact_name = 'Diana Davis', emergency_contact_phone = '555-0205' WHERE employee_id = 104;
UPDATE employees SET seniority_level = 'Mid', remote_worker = TRUE, phone_number = '555-0105', emergency_contact_name = 'Evan Wilson', emergency_contact_phone = '555-0206' WHERE employee_id = 105;

ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(5);

UPDATE departments SET department_head_id = 101, internal_code = 'ENG-01', is_active = TRUE, mailing_address = '123 Main St', building_code = 'B1' WHERE department_id = 1;
UPDATE departments SET department_head_id = 103, internal_code = 'HR-01', is_active = TRUE, mailing_address = '456 Oak St', building_code = 'B2' WHERE department_id = 2;
UPDATE departments SET department_head_id = 104, internal_code = 'MKT-01', is_active = TRUE, mailing_address = '789 Pine St', building_code = 'B3' WHERE department_id = 3;

ALTER TABLE project_assignments ADD COLUMN priority_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN project_lead_employee_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN complexity_rating VARCHAR(10);

UPDATE project_assignments SET priority_score = 9, budget_estimate = 50000.00, project_lead_employee_id = 101, milestone_date = '2023-06-30', complexity_rating = 'High' WHERE assignment_id = 1;
UPDATE project_assignments SET priority_score = 8, budget_estimate = 30000.00, project_lead_employee_id = 102, milestone_date = '2023-06-01', complexity_rating = 'High' WHERE assignment_id = 2;
UPDATE project_assignments SET priority_score = 7, budget_estimate = 10000.00, project_lead_employee_id = 103, milestone_date = '2023-05-01', complexity_rating = 'Low' WHERE assignment_id = 3;
UPDATE project_assignments SET priority_score = 6, budget_estimate = 20000.00, project_lead_employee_id = 104, milestone_date = '2023-07-01', complexity_rating = 'Medium' WHERE assignment_id = 4;
UPDATE project_assignments SET priority_score = 9, budget_estimate = 40000.00, project_lead_employee_id = 105, milestone_date = '2023-09-01', complexity_rating = 'High' WHERE assignment_id = 5;

ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE employee_performance ADD COLUMN development_plan_text TEXT;
ALTER TABLE employee_performance ADD COLUMN attendance_rate NUMERIC(5, 2);
ALTER TABLE employee_performance ADD COLUMN training_hours INTEGER;

UPDATE employee_performance SET reviewer_id = 101, next_review_date = '2023-12-31', development_plan_text = 'Learn Go', attendance_rate = 98.5, training_hours = 20 WHERE performance_id = 1;
UPDATE employee_performance SET reviewer_id = 101, next_review_date = '2023-12-31', development_plan_text = 'Advanced Security', attendance_rate = 99.0, training_hours = 30 WHERE performance_id = 2;
UPDATE employee_performance SET reviewer_id = 103, next_review_date = '2023-12-31', development_plan_text = 'HR Certification', attendance_rate = 97.0, training_hours = 15 WHERE performance_id = 3;
UPDATE employee_performance SET reviewer_id = 104, next_review_date = '2023-12-31', development_plan_text = 'Marketing Analytics', attendance_rate = 95.5, training_hours = 10 WHERE performance_id = 4;
UPDATE employee_performance SET reviewer_id = 105, next_review_date = '2023-12-31', development_plan_text = 'System Design', attendance_rate = 98.0, training_hours = 25 WHERE performance_id = 5;

ALTER TABLE department_resources ADD COLUMN resource_owner_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE department_resources ADD COLUMN maintenance_cost NUMERIC(10, 2);
ALTER TABLE department_resources ADD COLUMN depreciation_years INTEGER;
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN vendor_name VARCHAR(100);

UPDATE department_resources SET resource_owner_id = 101, maintenance_cost = 500.00, depreciation_years = 5, serial_number = 'SN-001', vendor_name = 'TechSource' WHERE resource_id = 1;
UPDATE department_resources SET resource_owner_id = 102, maintenance_cost = 200.00, depreciation_years = 3, serial_number = 'SN-002', vendor_name = 'CyberSystems' WHERE resource_id = 2;
UPDATE department_resources SET resource_owner_id = 103, maintenance_cost = 100.00, depreciation_years = 10, serial_number = 'SN-003', vendor_name = 'OfficeDepot' WHERE resource_id = 3;
UPDATE department_resources SET resource_owner_id = 104, maintenance_cost = 150.00, depreciation_years = 4, serial_number = 'SN-004', vendor_name = 'AdAgencyInc' WHERE resource_id = 4;
UPDATE department_resources SET resource_owner_id = 105, maintenance_cost = 300.00, depreciation_years = 5, serial_number = 'SN-005', vendor_name = 'DataCore' WHERE resource_id = 5;

ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory ADD COLUMN last_login TIMESTAMP;
ALTER TABLE staff_directory ADD COLUMN internal_note TEXT;
ALTER TABLE staff_directory ADD COLUMN system_role_id INTEGER;
ALTER TABLE staff_directory ADD COLUMN access_level INTEGER;
ALTER TABLE staff_directory ADD COLUMN security_clearance_code VARCHAR(20)