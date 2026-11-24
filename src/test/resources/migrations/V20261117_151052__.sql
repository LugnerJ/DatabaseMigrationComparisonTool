DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS organizational_units;
DROP TABLE IF EXISTS salary_grades;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS vendor_contracts;
DROP TABLE IF EXISTS project_milestones;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizational_units (
    unit_id INT PRIMARY KEY,
    unit_name VARCHAR(255) NOT NULL,
    region_code VARCHAR(10),
    established_date DATE,
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE company_departments (
    dept_id INT PRIMARY KEY,
    unit_id INT REFERENCES organizational_units(unit_id),
    dept_name VARCHAR(255) NOT NULL,
    manager_id INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE salary_grades (
    grade_level INT PRIMARY KEY,
    min_salary NUMERIC(12, 2),
    max_salary NUMERIC(12, 2),
    adjustment_factor FLOAT
);

CREATE TABLE employee_records (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255),
    dept_id INT REFERENCES company_departments(dept_id),
    grade_level INT REFERENCES salary_grades(grade_level),
    hire_date DATE,
    employment_status VARCHAR(50)
);

CREATE TABLE employee_performance (
    performance_id INT PRIMARY KEY,
    emp_id INT REFERENCES employee_records(emp_id),
    evaluation_date DATE,
    rating_score INT,
    comments TEXT,
    reviewer_name VARCHAR(255)
);

CREATE TABLE project_milestones (
    milestone_id INT PRIMARY KEY,
    project_code VARCHAR(50),
    description TEXT,
    due_date DATE,
    completion_status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employee_records(emp_id),
    milestone_id INT REFERENCES project_milestones(milestone_id),
    hours_allocated NUMERIC(10, 2),
    start_date DATE
);

CREATE TABLE audit_logs (
    log_id INT PRIMARY KEY,
    event_name VARCHAR(255),
    event_timestamp TIMESTAMP,
    actor_id INT,
    affected_table VARCHAR(100)
);

CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255),
    updated_by VARCHAR(100),
    last_modified TIMESTAMP
);

CREATE TABLE vendor_contracts (
    contract_id INT PRIMARY KEY,
    vendor_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    contract_value NUMERIC(15, 2),
    is_renewable BOOLEAN
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employee_records, employee_performance, project_assignments TO manager_user;
GRANT SELECT ON salary_grades, organizational_units, company_departments TO manager_user;

INSERT INTO organizational_units VALUES (1, 'North American Operations', 'NA', '2020-01-01', 5000000.00);
INSERT INTO organizational_units VALUES (2, 'European Operations', 'EU', '2020-06-15', 4500000.00);
INSERT INTO company_departments VALUES (10, 1, 'Engineering', 1001, TRUE);
INSERT INTO company_departments VALUES (11, 2, 'Sales', 1002, TRUE);
INSERT INTO salary_grades VALUES (1, 30000.00, 50000.00, 1.05);
INSERT INTO salary_grades VALUES (2, 50001.00, 80000.00, 1.07);
INSERT INTO employee_records VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 10, 2, '2021-02-10', 'Full-time');
INSERT INTO employee_records VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 11, 1, '2022-03-12', 'Full-time');
INSERT INTO employee_performance VALUES (1, 101, '2023-01-10', 5, 'Exemplary work', 'Manager A');
INSERT INTO employee_performance VALUES (2, 102, '2023-01-15', 4, 'Very good', 'Manager B');
INSERT INTO project_milestones VALUES (500, 'PRJ-001', 'Initial Setup', '2023-12-31', 'Completed');
INSERT INTO project_milestones VALUES (501, 'PRJ-002', 'Beta Testing', '2024-06-30', 'Pending');
INSERT INTO project_assignments VALUES (1001, 101, 500, 120.50, '2023-02-01');
INSERT INTO project_assignments VALUES (1002, 102, 501, 80.00, '2023-03-01');
INSERT INTO audit_logs VALUES (9001, 'INSERT_EMP', '2023-01-01 10:00:00', 99, 'employee_records');
INSERT INTO audit_logs VALUES (9002, 'UPDATE_SAL', '2023-01-02 11:00:00', 99, 'salary_grades');
INSERT INTO system_configurations VALUES ('MAINTENANCE_MODE', 'FALSE', 'admin', '2023-01-01 00:00:00');
INSERT INTO system_configurations VALUES ('SESSION_TIMEOUT', '3600', 'admin', '2023-01-01 00:00:00');
INSERT INTO vendor_contracts VALUES (8001, 'Global Cloud Services', '2023-01-01', '2025-12-31', 100000.00, TRUE);
INSERT INTO vendor_contracts VALUES (8002, 'Office Supplies Inc', '2023-01-01', '2024-01-01', 5000.00, FALSE);

ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN city VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN priority_level INT;
ALTER TABLE project_milestones ADD COLUMN lead_consultant VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE organizational_units ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE organizational_units ADD COLUMN physical_address TEXT;
ALTER TABLE company_departments ADD COLUMN floor_number INT;
ALTER TABLE company_departments ADD COLUMN access_code VARCHAR(50);
ALTER TABLE salary_grades ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE salary_grades ADD COLUMN performance_requirement TEXT;
ALTER TABLE employee_performance ADD COLUMN training_attended BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE system_configurations ADD COLUMN description TEXT;
ALTER TABLE system_configurations ADD COLUMN is_encrypted BOOLEAN;
ALTER TABLE vendor_contracts ADD COLUMN payment_terms VARCHAR(100);
ALTER TABLE vendor_contracts ADD COLUMN contact_person VARCHAR(255)