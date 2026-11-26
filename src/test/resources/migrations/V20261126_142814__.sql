DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_assets;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(department_id),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_band INTEGER,
    status VARCHAR(50)
);

CREATE TABLE department_assets (
    asset_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(department_id),
    asset_name VARCHAR(255),
    purchase_date DATE,
    value_usd NUMERIC(15, 2),
    serial_number VARCHAR(100)
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    performance_score INTEGER,
    reviewer_name VARCHAR(255),
    comments TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    role_description VARCHAR(500)
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 'ENG-001', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 'HR-001', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Finance', 'Building C', 'FIN-001', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Marketing', 'Building D', 'MKT-001', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Sales', 'Building E', 'SAL-001', TRUE, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 1, 'alice.s@corp.com', '2020-01-15', 5, 'Full-time');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 1, 'bob.j@corp.com', '2021-03-22', 4, 'Full-time');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 2, 'charlie.b@corp.com', '2019-11-10', 3, 'Full-time');

INSERT INTO department_assets VALUES (1, 1, 'MacBook Pro', '2023-05-10', 2500.00, 'SN-1001');
INSERT INTO department_assets VALUES (2, 1, 'Monitor 4K', '2023-06-12', 400.00, 'SN-1002');
INSERT INTO department_assets VALUES (3, 2, 'Office Chair', '2022-01-20', 300.00, 'SN-2001');

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON department_assets TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON audit_logs TO analyst_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN project_priority INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN approved_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE department_assets ADD COLUMN maintenance_due_date DATE;
ALTER TABLE department_assets ADD COLUMN current_user_id INTEGER;

INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INIT', 'departments', 1, 'system_admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INIT', 'departments', 2, 'system_admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INIT', 'departments', 3, 'system_admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INIT', 'departments', 4, 'system_admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INIT', 'departments', 5, 'system_admin');

UPDATE departments SET internal_code = 'INC-01', region_id = 10 WHERE department_id = 1;
UPDATE departments SET internal_code = 'INC-02', region_id = 11 WHERE department_id = 2;
UPDATE departments SET internal_code = 'INC-03', region_id = 12 WHERE department_id = 3;
UPDATE departments SET internal_code = 'INC-04', region_id = 13 WHERE department_id = 4;
UPDATE departments SET internal_code = 'INC-05', region_id = 14 WHERE department_id = 5;

UPDATE employees SET phone_number = '555-0101', emergency_contact = 'Sarah Smith' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102', emergency_contact = 'Jenny Jones' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103', emergency_contact = 'Lucy Brown' WHERE employee_id = 103;

UPDATE department_assets SET maintenance_due_date = '2025-01-01', current_user_id = 101 WHERE asset_id = 1;
UPDATE department_assets SET maintenance_due_date = '2025-02-01', current_user_id = 101 WHERE asset_id = 2;
UPDATE department_assets SET maintenance_due_date = '2025-03-01', current_user_id = 103 WHERE asset_id = 3;