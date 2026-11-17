DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER,
    priority_level VARCHAR(20),
    department_ref INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE employee_audit_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER,
    action_type VARCHAR(20),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value VARCHAR(255),
    new_value VARCHAR(255),
    updated_by VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON employees TO staff_role;
GRANT SELECT ON project_assignments TO staff_role;
GRANT manager_role TO app_user;

INSERT INTO departments (dept_id, dept_name, location, budget, manager_name) VALUES (1, 'Engineering', 'Building A', 500000, 'Alice Smith');
INSERT INTO departments (dept_id, dept_name, location, budget, manager_name) VALUES (2, 'Marketing', 'Building B', 250000, 'Bob Jones');
INSERT INTO departments (dept_id, dept_name, location, budget, manager_name) VALUES (3, 'Sales', 'Building C', 300000, 'Charlie Brown');
INSERT INTO departments (dept_id, dept_name, location, budget, manager_name) VALUES (4, 'HR', 'Building D', 150000, 'Diana Prince');
INSERT INTO departments (dept_id, dept_name, location, budget, manager_name) VALUES (5, 'Legal', 'Building E', 400000, 'Edward Norton');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000, 'Senior Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (103, 'Mike', 'Ross', 'mike.ross@corp.com', 5, '2019-11-10', 110000, 'Attorney');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (104, 'Rachel', 'Zane', 'rachel.zane@corp.com', 5, '2022-05-18', 95000, 'Paralegal');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (105, 'Donna', 'Paulsen', 'donna.p@corp.com', 4, '2018-02-20', 75000, 'HR Lead');

INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, hours_allocated, priority_level, department_ref) VALUES (101, 'Alpha', '2023-01-01', '2023-12-31', 1600, 'High', 1);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, hours_allocated, priority_level, department_ref) VALUES (102, 'Beta', '2023-02-01', '2023-06-01', 800, 'Medium', 1);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, hours_allocated, priority_level, department_ref) VALUES (103, 'Gamma', '2023-03-01', '2024-03-01', 2000, 'Critical', 5);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, hours_allocated, priority_level, department_ref) VALUES (104, 'Delta', '2023-04-01', '2023-09-01', 400, 'Low', 5);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, hours_allocated, priority_level, department_ref) VALUES (105, 'Epsilon', '2023-05-01', '2023-10-01', 500, 'Medium', 4);

INSERT INTO employee_audit_logs (emp_id, action_type, old_value, new_value, updated_by) VALUES (101, 'UPDATE', '75000', '85000', 'admin');
INSERT INTO employee_audit_logs (emp_id, action_type, old_value, new_value, updated_by) VALUES (103, 'UPDATE', '100000', '110000', 'admin');
INSERT INTO employee_audit_logs (emp_id, action_type, old_value, new_value, updated_by) VALUES (105, 'INSERT', NULL, '75000', 'hr_system');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE employee_audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE employee_audit_logs ADD COLUMN ip_address VARCHAR(45);

UPDATE departments SET internal_code = 'ENG-01', department_head_id = 102 WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01', department_head_id = 101 WHERE dept_id = 2;
UPDATE departments SET internal_code = 'SLS-01', department_head_id = 103 WHERE dept_id = 3;
UPDATE departments SET internal_code = 'HR-01', department_head_id = 105 WHERE dept_id = 4;
UPDATE departments SET internal_code = 'LEG-01', department_head_id = 103 WHERE dept_id = 5;

UPDATE employees SET middle_name = 'L', tax_id = 'TAX-101' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'M', tax_id = 'TAX-102' WHERE emp_id = 102;
UPDATE employees SET middle_name = 'X', tax_id = 'TAX-103' WHERE emp_id = 103;
UPDATE employees SET middle_name = 'Y', tax_id = 'TAX-104' WHERE emp_id = 104;
UPDATE employees SET middle_name = 'Z', tax_id = 'TAX-105' WHERE emp_id = 105;

UPDATE project_assignments SET status = 'In Progress', client_name = 'Acme Corp' WHERE assignment_id = 1;
UPDATE project_assignments SET status = 'Completed', client_name = 'Globex' WHERE assignment_id = 2;
UPDATE project_assignments SET status = 'Planning', client_name = 'Soylent' WHERE assignment_id = 3;
UPDATE project_assignments SET status = 'On Hold', client_name = 'Umbrella' WHERE assignment_id = 4;
UPDATE project_assignments SET status = 'In Progress', client_name = 'Initech' WHERE assignment_id = 5;

UPDATE employee_audit_logs SET severity_level = 'Low', ip_address = '192.168.1.1' WHERE log_id = 1;
UPDATE employee_audit_logs SET severity_level = 'Medium', ip_address = '192.168.1.2' WHERE log_id = 2;
UPDATE employee_audit_logs SET severity_level = 'High', ip_address = '192.168.1.3' WHERE log_id = 3;

ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(10);
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employee_audit_logs ADD COLUMN comment_text TEXT;
ALTER TABLE employee_audit_logs ADD COLUMN verified_by VARCHAR(50);

UPDATE project_assignments SET budget_estimate = 50000, project_lead = 'Alice' WHERE assignment_id = 1;
UPDATE project_assignments SET budget_estimate = 20000, project_lead = 'Bob' WHERE assignment_id = 2;
UPDATE project_assignments SET budget_estimate = 100000, project_lead = 'Charlie' WHERE assignment_id = 3;
UPDATE project_assignments SET budget_estimate = 5000, project_lead = 'Diana' WHERE assignment_id = 4;
UPDATE project_assignments SET budget_estimate = 15000, project_lead = 'Edward' WHERE assignment_id = 5;

UPDATE employees SET office_number = 'A101', parking_spot = 'P1' WHERE emp_id = 101;
UPDATE employees SET office_number = 'A102', parking_spot = 'P2' WHERE emp_id = 102;
UPDATE employees SET office_number = 'E501', parking_spot = 'P5' WHERE emp_id = 103;
UPDATE employees SET office_number = 'E502', parking_spot = 'P6' WHERE emp_id = 104;
UPDATE employees SET office_number = 'D401', parking_spot = 'P4' WHERE emp_id = 105;

UPDATE departments SET division = 'Operations', cost_center = 'CC-100' WHERE dept_id = 1;
UPDATE departments SET division = 'Sales', cost_center = 'CC-200' WHERE dept_id = 2;
UPDATE departments SET division = 'Admin', cost_center = 'CC-300' WHERE dept_id = 3;
UPDATE departments SET division = 'HR', cost_center = 'CC-400' WHERE dept_id = 4;
UPDATE departments SET division = 'Legal', cost_center = 'CC-500' WHERE dept_id = 5;

UPDATE employee_audit_logs SET comment_text = 'Salary adjustment based on performance', verified_by = 'Manager_A' WHERE log_id = 1;
UPDATE employee_audit_logs SET comment_text = 'Promotion adjustment', verified_by = 'Manager_B' WHERE log_id = 2;
UPDATE employee_audit_logs SET comment_text = 'New hire setup', verified_by = 'Admin_User' WHERE log_id = 3;

ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN risk_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(20);
ALTER TABLE employee_audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE employee_audit_logs ADD COLUMN system_origin VARCHAR(50);

UPDATE employees SET emergency_contact_name = 'Family', emergency_contact_phone = '555-0101' WHERE emp_id = 101;
UPDATE employees SET emergency_contact_name = 'Friend', emergency_contact_phone = '555-0102' WHERE emp_id = 102;
UPDATE employees SET emergency_contact_name = 'Partner', emergency_contact_phone = '555-0103' WHERE emp_id = 103;
UPDATE employees SET emergency_contact_name = 'Brother', emergency_contact_phone = '555-0104' WHERE emp_id = 104;
UPDATE employees SET emergency_contact_name = 'Sister', emergency_contact_phone = '555-0105' WHERE emp_id = 105;

UPDATE departments SET parent_dept_id = NULL, is_active = TRUE WHERE dept_id = 1;
UPDATE departments SET parent_dept_id = 1, is_active = TRUE WHERE dept_id = 2;
UPDATE departments SET parent_dept_id = 1, is_active = TRUE WHERE dept_id = 3;
UPDATE departments SET parent_dept_id = NULL, is_active = TRUE WHERE dept_id = 4;
UPDATE departments SET parent_dept_id = NULL, is_active = TRUE WHERE dept_id = 5;

UPDATE project_assignments SET risk_score = 10, phase = 'Design' WHERE assignment_id = 1;
UPDATE project_assignments SET risk_score = 5, phase = 'Dev' WHERE assignment_id = 2;
UPDATE project_assignments SET risk_score = 50, phase = 'Test' WHERE assignment_id = 3;
UPDATE project_assignments SET risk_score = 2, phase = 'Plan' WHERE assignment_id = 4;
UPDATE project_assignments SET risk_score = 8, phase = 'Dev' WHERE assignment_id = 5;

UPDATE employee_audit_logs SET request_id = 'REQ-001', system_origin = 'ERP' WHERE log_id = 1;
UPDATE employee_audit_logs SET request_id = 'REQ-002', system_origin = 'HRIS' WHERE log_id = 2;
UPDATE employee_audit_logs SET request_id = 'REQ-003', system_origin = 'CRM' WHERE log_id = 3;