DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_assets;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS finance_auditor;

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER finance_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES company_departments(dept_id),
    hire_date DATE,
    salary_grade INTEGER,
    email_address VARCHAR(255) UNIQUE
);

CREATE TABLE department_assets (
    asset_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    asset_name VARCHAR(100),
    purchase_value NUMERIC(12, 2),
    maintenance_interval_days INTEGER
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    review_date DATE,
    rating_score INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    project_code VARCHAR(20),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER
);

GRANT SELECT, INSERT, UPDATE ON company_departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_records TO hr_manager;
GRANT SELECT ON department_assets TO finance_auditor;
GRANT SELECT ON employee_performance TO finance_auditor;

INSERT INTO company_departments (dept_id, dept_name, location_code, budget_allocation) VALUES (1, 'Engineering', 'NYC', 500000.00);
INSERT INTO company_departments (dept_id, dept_name, location_code, budget_allocation) VALUES (2, 'Human Resources', 'LON', 200000.00);
INSERT INTO company_departments (dept_id, dept_name, location_code, budget_allocation) VALUES (3, 'Finance', 'TOK', 350000.00);

INSERT INTO employee_records VALUES (101, 'John', 'Doe', 1, '2020-01-15', 5, 'j.doe@company.com');
INSERT INTO employee_records VALUES (102, 'Jane', 'Smith', 1, '2021-03-22', 4, 'j.smith@company.com');
INSERT INTO employee_records VALUES (103, 'Alice', 'Brown', 2, '2019-11-10', 3, 'a.brown@company.com');
INSERT INTO employee_records VALUES (104, 'Bob', 'Wilson', 3, '2022-05-05', 4, 'b.wilson@company.com');

INSERT INTO department_assets VALUES (5001, 1, 'Server Cluster A', 15000.00, 30);
INSERT INTO department_assets VALUES (5002, 1, 'Workstation HP', 2000.00, 90);
INSERT INTO department_assets VALUES (5003, 3, 'Financial Software License', 8000.00, 365);

INSERT INTO employee_performance VALUES (1, 101, '2023-01-01', 9, 'Excellent performance', 'Manager A');
INSERT INTO employee_performance VALUES (2, 102, '2023-01-01', 8, 'Good performance', 'Manager A');
INSERT INTO employee_performance VALUES (3, 103, '2023-02-01', 7, 'Satisfactory', 'Manager B');
INSERT INTO employee_performance VALUES (4, 104, '2023-02-01', 9, 'High achiever', 'Manager C');

INSERT INTO project_assignments VALUES (9001, 101, 'PROJ-X', '2023-01-01', '2023-12-31', 100);
INSERT INTO project_assignments VALUES (9002, 102, 'PROJ-Y', '2023-02-01', '2023-06-01', 50);
INSERT INTO project_assignments VALUES (9003, 104, 'PROJ-Z', '2023-03-01', '2024-03-01', 100);

ALTER TABLE company_departments ADD COLUMN description TEXT;
ALTER TABLE company_departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN office_building VARCHAR(50);
ALTER TABLE department_assets ADD COLUMN status_tag VARCHAR(20);
ALTER TABLE department_assets ADD COLUMN last_audit_date DATE;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN feedback_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_flag BOOLEAN;

INSERT INTO company_departments (dept_id, dept_name, location_code, budget_allocation, description, head_of_department) VALUES (4, 'Marketing', 'BER', 150000.00, 'Global advertising', 'Sarah King');
INSERT INTO company_departments (dept_id, dept_name, location_code, budget_allocation, description, head_of_department) VALUES (5, 'Legal', 'PAR', 100000.00, 'Compliance and contracts', 'Marc Dubois');
INSERT INTO company_departments (dept_id, dept_name, location_code, budget_allocation, description, head_of_department) VALUES (6, 'R&D', 'TOK', 600000.00, 'Future technologies', 'Kenji Sato');
INSERT INTO employee_records VALUES (201, 'Charlie', 'Davis', 4, '2023-06-01', 2, 'c.davis@company.com', '555-0101', 'Bldg-A');
INSERT INTO employee_records VALUES (202, 'Diana', 'Prince', 5, '2023-07-01', 6, 'd.prince@company.com', '555-0102', 'Bldg-B');
INSERT INTO employee_records VALUES (203, 'Edward', 'Norton', 6, '2023-08-01', 5, 'e.norton@company.com', '555-0103', 'Bldg-C');
INSERT INTO department_assets VALUES (6001, 4, 'Canon Printer', 500.00, 180, 'Operational', '2023-01-10');
INSERT INTO department_assets VALUES (6002, 5, 'Scanner Pro', 300.00, 365, 'New', '2023-02-15');
INSERT INTO department_assets VALUES (6003, 6, 'Lab Equipment', 50000.00, 30, 'Active', '2023-03-20');
INSERT INTO employee_performance VALUES (5, 201, '2023-09-01', 8, 'Steady start', 'Manager D', 10, 'Quarterly');
INSERT INTO employee_performance VALUES (6, 202, '2023-09-01', 9, 'Great legal insight', 'Manager E', 11, 'Quarterly');
INSERT INTO employee_performance VALUES (7, 203, '2023-10-01', 10, 'Excellent R&D work', 'Manager F', 12, 'Project Review');
INSERT INTO project_assignments VALUES (9004, 201, 'MKT-01', '2023-06-01', '2023-12-01', 100, 1, TRUE);
INSERT INTO project_assignments VALUES (9005, 202, 'LEG-99', '2023-07-01', '2024-07-01', 80, 2, FALSE);
INSERT INTO project_assignments VALUES (9006, 203, 'RD-X1', '2023-08-01', '2025-08-01', 100, 1, TRUE);

UPDATE company_departments SET description = 'Main Engineering Lab' WHERE dept_id = 1;
UPDATE company_departments SET description = 'HR Operations' WHERE dept_id = 2;
UPDATE company_departments SET description = 'Finance Reporting' WHERE dept_id = 3;
UPDATE employee_records SET phone_number = '999-000-111' WHERE emp_id = 101;
UPDATE employee_records SET phone_number = '999-000-222' WHERE emp_id = 102;
UPDATE employee_records SET office_building = 'Alpha-Wing' WHERE emp_id = 103;
UPDATE department_assets SET status_tag = 'In Use' WHERE asset_id = 5001;
UPDATE employee_performance SET reviewer_name = 'Director John' WHERE review_id = 1;
UPDATE project_assignments SET priority_level = 3 WHERE assignment_id = 9001;
UPDATE company_departments SET budget_allocation = 550000.00 WHERE dept_id = 1;
UPDATE employee_records SET salary_grade = 6 WHERE emp_id = 101;
UPDATE department_assets SET maintenance_interval_days = 45 WHERE asset_id = 5001;
UPDATE employee_performance SET rating_score = 10 WHERE review_id = 1;
UPDATE project_assignments SET billable_flag = TRUE WHERE assignment_id = 9002;
UPDATE company_departments SET location_code = 'NYC-01' WHERE dept_id = 1;
UPDATE employee_records SET office_building = 'Central-Tower' WHERE emp_id = 101;
UPDATE department_assets SET asset_name = 'Server Cluster B' WHERE asset_id = 5001;
UPDATE employee_performance SET feedback_type = 'Annual' WHERE review_id = 1;
UPDATE project_assignments SET priority_level = 1 WHERE assignment_id = 9003;
UPDATE company_departments SET dept_name = 'Systems Engineering' WHERE dept_id = 1;
UPDATE employee_records SET email_address = 'john.d.new@company.com' WHERE emp_id = 101;
UPDATE department_assets SET last_audit_date = '2023-11-01' WHERE asset_id = 5001;
UPDATE employee_performance SET comments = 'Outstanding performance.' WHERE review_id = 1;
UPDATE project_assignments SET end_date = '2024-12-31' WHERE assignment_id = 9001;
UPDATE company_departments SET head_of_department = 'Jane Doe' WHERE dept_id = 1;
UPDATE employee_records SET hire_date = '2020-01-20' WHERE emp_id = 101;
UPDATE department_assets SET status_tag = 'Functional' WHERE asset_id = 5002;
UPDATE employee_performance SET reviewer_id = 999 WHERE review_id = 1;
UPDATE project_assignments SET allocation_percentage = 95 WHERE assignment_id = 9001;
UPDATE company_departments SET is_active = TRUE WHERE dept_id = 1;
UPDATE employee_records SET salary_grade = 7 WHERE emp_id = 102;
UPDATE department_assets SET purchase_value = 2500.00 WHERE asset_id = 5002;
UPDATE employee_performance SET feedback_type = 'Performance Review' WHERE review_id = 2;
UPDATE project_assignments SET priority_level = 2 WHERE assignment_id = 9002;
UPDATE company_departments SET description = 'Core Operations' WHERE dept_id = 4;
UPDATE employee_records SET office_building = 'East Wing' WHERE emp_id = 201;
UPDATE department_assets SET last_audit_date = '2023-12-01' WHERE asset_id = 6001;
UPDATE employee_performance SET comments = 'Good progress shown' WHERE review_id = 5;
UPDATE project_assignments SET end_date = '2023-12-31' WHERE assignment_id = 9004;
UPDATE company_departments SET location_code = 'BER-01' WHERE dept_id = 4;
UPDATE employee_records SET phone_number = '555-1234' WHERE emp_id = 201;
UPDATE department_assets SET status_tag = 'Active' WHERE asset_id = 6001;
UPDATE employee_performance SET reviewer_id = 10 WHERE review_id = 5;
UPDATE project_assignments SET billable_flag = TRUE WHERE assignment_id = 9004;
UPDATE company_departments SET budget_allocation = 160000.00 WHERE dept_id = 4;
UPDATE employee_records SET salary_grade = 3 WHERE emp_id = 201;
UPDATE department_assets SET purchase_value = 550.00 WHERE asset_id = 6001;
UPDATE employee_performance SET rating_score = 9 WHERE review_id = 5;
UPDATE project_assignments SET priority_level = 2 WHERE assignment_id = 9004;
UPDATE company_departments SET dept_name = 'Digital Marketing' WHERE dept_id = 4;
UPDATE employee_records SET email_address = 'charlie.davis.new@company.com' WHERE emp_id = 201;
UPDATE department_assets SET last_audit_date = '2023-12-05' WHERE asset_id = 6001;
UPDATE employee_performance SET comments = 'Consistent delivery' WHERE review_id = 5;
UPDATE project_assignments SET end_date = '2024-06-01' WHERE assignment_id = 9004;
UPDATE company_departments SET head_of_department = 'Sarah L. King' WHERE dept_id = 4;
UPDATE employee_records SET hire_date = '2023-06-15' WHERE emp_id = 201;
UPDATE department_assets SET status_tag = 'In Service' WHERE asset_id = 6001;
UPDATE employee_performance SET reviewer_id = 11 WHERE review_id = 5;
UPDATE project_assignments SET allocation_percentage = 100 WHERE assignment_id = 9004;
UPDATE company_departments SET is_active = TRUE WHERE dept_id = 4;
UPDATE employee_records SET salary_grade = 4 WHERE emp_id = 201;
UPDATE department_assets SET purchase_value = 600.00 WHERE asset_id = 6001;
UPDATE employee_performance SET feedback_type = 'Quarterly Review' WHERE review_id = 5;
UPDATE project_assignments SET priority_level = 1 WHERE assignment_id = 9004;
UPDATE company_departments SET description = 'Global Marketing Branch' WHERE dept_id = 4;
UPDATE employee_records SET office_building = 'Alpha Building' WHERE emp_id = 201;
UPDATE department_assets SET last_audit_date = '2023-12-10' WHERE asset_id = 6001;
UPDATE employee_performance SET comments = 'Strong start in marketing' WHERE review_id = 5;
UPDATE project_assignments SET end_date = '2024-12-01' WHERE assignment_id = 9004;
UPDATE company_departments SET location_code = 'BER-02' WHERE dept_id = 4;
UPDATE employee_records SET phone_number = '555-8888' WHERE emp_id = 201;
UPDATE department_assets SET status_tag = 'Operational' WHERE asset_id = 6001;
UPDATE employee_performance SET reviewer_id = 12 WHERE review_id = 5;
UPDATE project_assignments SET billable_flag = FALSE WHERE assignment_id = 9004;
UPDATE company_departments SET budget_allocation = 170000.00 WHERE dept_id = 4;
UPDATE employee_records SET salary_grade = 5 WHERE emp_id = 201;
UPDATE department_assets SET purchase_value = 650.00 WHERE asset_id = 6001;
UPDATE employee_performance SET rating_score = 9 WHERE review_id = 5;
UPDATE project_assignments SET priority_level = 2 WHERE assignment_id = 9004;
UPDATE company_departments SET dept_name = 'Digital Strategy' WHERE dept_id = 4;
UPDATE employee_records SET email_address = 'charlie.d.marketing@company.com' WHERE emp_id = 201;
UPDATE department_assets SET last_audit_date = '2023-12-15' WHERE asset_id = 6001;
UPDATE employee_performance SET comments = 'Exceptional results' WHERE review_id = 5;
UPDATE project_assignments SET end_date = '2025-06-01' WHERE assignment_id = 9004;
UPDATE company_departments SET head_of_department = 'Sarah L. King-Smith' WHERE dept_id = 4;
UPDATE employee_records SET hire_date = '2023-06-20' WHERE emp_id = 201;
UPDATE department_assets SET status_tag = 'Fully Operational' WHERE asset_id = 6001;
UPDATE employee_performance SET reviewer_id = 13 WHERE review_id = 5;
UPDATE project_assignments SET allocation_percentage = 90 WHERE assignment_id = 9004;
UPDATE company_departments SET is_active = TRUE WHERE dept_id = 4;
UPDATE employee_records SET salary_grade = 6 WHERE emp_id = 201;
UPDATE department_assets SET purchase_value = 700.00 WHERE asset_id = 6001;
UPDATE employee_performance SET feedback_type = 'End of Year Review' WHERE review_id = 5;
UPDATE project_assignments SET priority_level = 3 WHERE assignment_id = 9004;