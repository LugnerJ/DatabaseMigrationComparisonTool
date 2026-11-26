DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS system_audit_logs;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS reporting_user;

CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    cost_center VARCHAR(50),
    office_location VARCHAR(255),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER,
    salary DECIMAL(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (dept_id) REFERENCES company_departments(dept_id)
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER,
    review_date DATE,
    performance_score INTEGER,
    reviewer_name VARCHAR(255),
    comments TEXT,
    FOREIGN KEY (emp_id) REFERENCES employee_records(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    utilization_percentage INTEGER,
    FOREIGN KEY (emp_id) REFERENCES employee_records(emp_id)
);

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    user_name VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON company_departments TO service_admin;
GRANT SELECT, INSERT, UPDATE ON employee_records TO service_admin;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_admin;
GRANT SELECT, INSERT ON system_audit_logs TO service_admin;

GRANT SELECT ON company_departments TO reporting_user;
GRANT SELECT ON employee_records TO reporting_user;
GRANT SELECT ON employee_performance TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

INSERT INTO company_departments (dept_id, dept_name, cost_center, office_location, budget_allocation) VALUES (1, 'Engineering', 'CC-100', 'New York', 5000000.00);
INSERT INTO company_departments (dept_id, dept_name, cost_center, office_location, budget_allocation) VALUES (2, 'Human Resources', 'CC-101', 'London', 1000000.00);
INSERT INTO company_departments (dept_id, dept_name, cost_center, office_location, budget_allocation) VALUES (3, 'Sales', 'CC-102', 'Berlin', 2500000.00);

INSERT INTO employee_records (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (101, 'John', 'Doe', 'jdoe@company.com', '2020-01-15', 1, 85000.00);
INSERT INTO employee_records (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@company.com', '2019-03-22', 2, 72000.00);
INSERT INTO employee_records (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (103, 'Robert', 'Brown', 'rbrown@company.com', '2021-06-10', 3, 95000.00);

INSERT INTO employee_performance (review_id, emp_id, review_date, performance_score, reviewer_name, comments) VALUES (5001, 101, '2023-12-01', 9, 'Alice Manager', 'Excellent technical contribution.');
INSERT INTO employee_performance (review_id, emp_id, review_date, performance_score, reviewer_name, comments) VALUES (5002, 102, '2023-12-05', 8, 'Bob Director', 'Consistent performance in HR operations.');
INSERT INTO employee_performance (review_id, emp_id, review_date, performance_score, reviewer_name, comments) VALUES (5003, 103, '2023-11-20', 7, 'Charlie Lead', 'Strong sales performance this quarter.');

INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, utilization_percentage) VALUES (9001, 101, 'Cloud Migration', '2024-01-01', '2024-12-31', 100);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, utilization_percentage) VALUES (9002, 102, 'HR Portal Update', '2024-02-01', '2024-06-30', 50);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, utilization_percentage) VALUES (9003, 103, 'Global Sales Drive', '2024-01-15', '2024-09-30', 85);

INSERT INTO system_audit_logs (event_type, user_name, details) VALUES ('INIT_MIGRATION', 'db_admin', 'Tables created and users provisioned.');
INSERT INTO system_audit_logs (event_type, user_name, details) VALUES ('DATA_SEED', 'db_admin', 'Initial department, employee, and project data inserted.');

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment_text TEXT;
ALTER TABLE employee_records ADD COLUMN home_address TEXT;
ALTER TABLE employee_records ADD COLUMN date_of_birth DATE;
ALTER TABLE project_assignments ADD COLUMN client_reference_code VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employee_records ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN reviewer_email VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employee_records ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_performance ADD COLUMN feedback_status VARCHAR(50);