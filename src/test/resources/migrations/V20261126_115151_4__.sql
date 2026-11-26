DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code CHAR(5),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    emergency_contact VARCHAR(100),
    address_line1 VARCHAR(200),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    role_description TEXT
);
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_app;
GRANT SELECT, INSERT ON employee_details TO service_app;
GRANT SELECT ON project_assignments TO service_app;
INSERT INTO departments (dept_id, dept_name, budget, location_code) VALUES (1, 'Engineering', 500000.00, 'NYC01');
INSERT INTO departments (dept_id, dept_name, budget, location_code) VALUES (2, 'Marketing', 250000.00, 'LA001');
INSERT INTO departments (dept_id, dept_name, budget, location_code) VALUES (3, 'Human Resources', 150000.00, 'CHI01');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 92000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Alice', 'Johnson', 'alice.j@corp.com', '2021-06-10', 70000.00, 2);
INSERT INTO employee_details (detail_id, emp_id, emergency_contact, address_line1, city, zip_code) VALUES (1, 101, 'Mary Doe', '123 Maple St', 'New York', '10001');
INSERT INTO employee_details (detail_id, emp_id, emergency_contact, address_line1, city, zip_code) VALUES (2, 102, 'Robert Smith', '456 Oak Ave', 'Brooklyn', '11201');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role_description) VALUES (501, 101, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Lead Architect');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role_description) VALUES (502, 102, 'Data Warehouse', '2023-02-01', '2023-11-30', 'Data Engineer');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role_description) VALUES (503, 103, 'Global Campaign', '2023-05-01', '2023-09-01', 'Brand Manager');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN seniority_level INTEGER DEFAULT 1;
ALTER TABLE employee_details ADD COLUMN country_code CHAR(2);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER DEFAULT 3;
INSERT INTO departments (dept_id, dept_name, budget, location_code, internal_code) VALUES (4, 'Legal', 300000.00, 'DC001', 'LEG-01');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, seniority_level) VALUES (104, 'Bob', 'Brown', 'bob.b@corp.com', '2022-02-01', 95000.00, 4, 3);
INSERT INTO employee_details (detail_id, emp_id, emergency_contact, address_line1, city, zip_code, country_code) VALUES (3, 104, 'Charlie Brown', '789 Pine Ln', 'Washington', '20001', 'US');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role_description, priority_level) VALUES (504, 104, 'Compliance Audit', '2023-08-01', '2024-02-01', 'Legal Counsel', 1);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE employee_details ADD COLUMN personal_email VARCHAR(100);
INSERT INTO departments (dept_id, dept_name, budget, location_code, internal_code, manager_id, office_floor) VALUES (5, 'Operations', 400000.00, 'SEA01', 'OPS-01', 101, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, seniority_level, performance_rating, last_review_date) VALUES (105, 'Eve', 'White', 'eve.w@corp.com', '2022-09-15', 65000.00, 5, 2, 4, '2023-12-01');
INSERT INTO employee_details (detail_id, emp_id, emergency_contact, address_line1, city, zip_code, country_code, phone_number, personal_email) VALUES (4, 105, 'Frank White', '101 Cedar Rd', 'Seattle', '98101', 'US', '555-0199', 'eve.w@gmail.com');
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN category VARCHAR(50);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role_description, priority_level, budget_estimate, status, category) VALUES (505, 105, 'Logistics Refactor', '2023-10-01', '2024-05-01', 'Operations Specialist', 2, 50000.00, 'In Progress', 'Optimization');
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN social_security_last4 CHAR(4);
ALTER TABLE employee_details ADD COLUMN medical_provider VARCHAR(100);
INSERT INTO departments (dept_id, dept_name, budget, location_code, internal_code, manager_id, office_floor, department_head_email, facility_manager) VALUES (6, 'R&D', 1000000.00, 'SF001', 'RD-01', 102, 5, 'rd.head@corp.com', 'Sarah Tech');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, seniority_level, performance_rating, last_review_date, bonus_percentage, active_status) VALUES (106, 'Grace', 'Hopper', 'grace.h@corp.com', '2023-01-20', 120000.00, 6, 5, 5, '2023-11-15', 0.15, TRUE);
INSERT INTO employee_details (detail_id, emp_id, emergency_contact, address_line1, city, zip_code, country_code, phone_number, personal_email, social_security_last4, medical_provider) VALUES (5, 106, 'Naval Academy', '202 Silicon Wy', 'San Francisco', '94105', 'US', '555-8888', 'grace.h@fastmail.com', '9999', 'Blue Cross');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role_description, priority_level, budget_estimate, status, category) VALUES (506, 106, 'Next Gen AI', '2024-01-01', '2025-01-01', 'Principal Engineer', 1, 500000.00, 'Planned', 'Innovation');
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN milestones_count INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_business_unit VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN driving_license_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN allergy_notes TEXT;
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role_description, priority_level, budget_estimate, status, category, hours_allocated, client_reference, milestones_count) VALUES (507, 101, 'Internal Tooling', '2023-11-01', '2024-06-01', 'Lead Developer', 2, 20000.00, 'In Progress', 'DevOps', 120, 'REF-001', 4);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, seniority_level, performance_rating, last_review_date, bonus_percentage, active_status, secondary_email, office_room_number) VALUES (107, 'Hank', 'Hill', 'hank.h@corp.com', '2023-05-05', 55000.00, 3, 2, 3, '2023-11-20', 0.05, TRUE, 'hank.h@propane.com', 'B-102');
INSERT INTO employee_details (detail_id, emp_id, emergency_contact, address_line1, city, zip_code, country_code, phone_number, personal_email, social_security_last4, medical_provider, driving_license_number, allergy_notes) VALUES (6, 107, 'Peggy Hill', '84 Rainy St', 'Arlen', '75001', 'US', '555-7777', 'hank.h@gmail.com', '1111', 'Aetna', 'DL-TEX-999', 'Pollen');
UPDATE departments SET is_remote_friendly = TRUE, primary_business_unit = 'Corporate' WHERE dept_id = 1;
UPDATE departments SET is_remote_friendly = FALSE, primary_business_unit = 'Field' WHERE dept_id = 5;
UPDATE departments SET is_remote_friendly = TRUE, primary_business_unit = 'Shared Services' WHERE dept_id = 6;
ALTER TABLE departments ADD COLUMN region VARCHAR(20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level VARCHAR(10);
UPDATE departments SET region = 'North' WHERE dept_id = 1;
UPDATE departments SET region = 'West' WHERE dept_id = 6;
UPDATE employees SET middle_name = 'James', preferred_name = 'Jim' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'Lee', preferred_name = 'Jane' WHERE emp_id = 102;
UPDATE employees SET middle_name = 'Marie', preferred_name = 'Alice' WHERE emp_id = 103;
UPDATE project_assignments SET risk_assessment_score = 1, security_clearance_level = 'Level-1' WHERE assignment_id = 506;
UPDATE project_assignments SET risk_assessment_score = 3, security_clearance_level = 'Level-2' WHERE assignment_id = 505;
UPDATE project_assignments SET risk_assessment_score = 2, security_clearance_level = 'Level-1' WHERE assignment_id = 507;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN tax_filing_status VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_relationship VARCHAR(50);
UPDATE departments SET last_audit_date = '2023-01-01', fiscal_year_start_month = 1 WHERE dept_id = 1;
UPDATE employees SET remote_work_eligibility = TRUE, tax_filing_status = 'Single' WHERE emp_id = 101;
UPDATE employees SET remote_work_eligibility = FALSE, tax_filing_status = 'Married' WHERE emp_id = 102;
UPDATE employee_details SET passport_number = 'A12345678', emergency_relationship = 'Spouse' WHERE detail_id = 1;
UPDATE employee_details SET passport_number = 'B87654321', emergency_relationship = 'Parent' WHERE detail_id = 2;
INSERT INTO departments (dept_id, dept_name, budget, location_code, internal_code, manager_id, office_floor, department_head_email, facility_manager, is_remote_friendly, primary_business_unit, region, last_audit_date, fiscal_year_start_month) VALUES (7, 'Sales', 600000.00, 'NY002', 'SAL-01', 103, 1, 'sales.head@corp.com', 'Bill Gates', TRUE, 'Revenue', 'North', '2023-02-15', 4);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, seniority_level, performance_rating, last_review_date, bonus_percentage, active_status, secondary_email, office_room_number, middle_name, preferred_name, remote_work_eligibility, tax_filing_status) VALUES (108, 'Dan', 'Driver', 'dan.d@corp.com', '2023-06-01', 60000.00, 7, 2, 4, '2023-12-15', 0.08, TRUE, 'dan.d@sales.com', 'A-201', 'Ray', 'Dan', TRUE, 'Single');
INSERT INTO employee_details (detail_id, emp_id, emergency_contact, address_line1, city, zip_code, country_code, phone_number, personal_email, social_security_last4, medical_provider, driving_license_number, allergy_notes, passport_number, emergency_relationship) VALUES (7, 108, 'Sara Driver', '999 High Wy', 'NYC', '10002', 'US', '555-4444', 'dan.d@gmail.com', '4444', 'Cigna', 'DL-NY-123', 'None', 'C11223344', 'Spouse');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, role_description, priority_level, budget_estimate, status, category, hours_allocated, client_reference, milestones_count, risk_assessment_score, security_clearance_level) VALUES (508, 108, 'Q4 Sales Growth', '2023-09-01', '2023-12-31', 'Sales Representative', 2, 15000.00, 'Completed', 'Sales', 300, 'REF-999', 2, 1, 'Level-1');
ALTER TABLE departments ADD COLUMN security_level_threshold INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_phone_number VARCHAR(15);
UPDATE departments SET security_level_threshold = 5 WHERE dept_id = 6;
UPDATE employees SET preferred_language = 'English' WHERE emp_id = 106;
UPDATE employee_details SET emergency_phone_number = '555-0000' WHERE detail_id = 5;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO service_app;