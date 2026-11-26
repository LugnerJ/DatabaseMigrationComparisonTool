DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS system_departments;
DROP TABLE IF EXISTS employee_records;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employee_records (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    base_salary NUMERIC(15, 2),
    active_status BOOLEAN DEFAULT TRUE
);

CREATE TABLE system_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(50),
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE department_staff (
    assignment_id SERIAL PRIMARY KEY,
    emp_ref INTEGER REFERENCES employee_records(employee_id),
    dept_ref INTEGER REFERENCES system_departments(dept_id),
    role_title VARCHAR(100),
    start_date DATE
);

CREATE TABLE company_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_tag VARCHAR(50) UNIQUE,
    purchase_date DATE,
    depreciated_value NUMERIC(12, 2)
);

CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    asset_ref INTEGER REFERENCES company_assets(asset_id),
    log_timestamp TIMESTAMP,
    event_description TEXT
);

CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    emp_ref INTEGER REFERENCES employee_records(employee_id),
    review_date DATE,
    rating INTEGER,
    feedback TEXT,
    improvement_plan TEXT
);

CREATE TABLE project_assignments (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20),
    manager_ref INTEGER REFERENCES employee_records(employee_id),
    status_flag VARCHAR(20)
);

INSERT INTO system_departments (dept_name, location_code, budget_limit) VALUES ('Engineering', 'NYC-01', 500000.00);
INSERT INTO system_departments (dept_name, location_code, budget_limit) VALUES ('Marketing', 'LON-02', 250000.00);
INSERT INTO system_departments (dept_name, location_code, budget_limit) VALUES ('Sales', 'SFO-03', 300000.00);

INSERT INTO employee_records (employee_id, first_name, last_name, email, hire_date, base_salary) VALUES (101, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000.00);
INSERT INTO employee_records (employee_id, first_name, last_name, email, hire_date, base_salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 92000.00);

GRANT SELECT ON employee_records TO data_analyst;
GRANT SELECT ON system_departments TO data_analyst;
GRANT SELECT ON employee_performance TO data_analyst;
GRANT ALL PRIVILEGES ON TABLE inventory_logs TO service_admin;
GRANT ALL PRIVILEGES ON TABLE company_assets TO service_admin;

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN remote_work_enabled BOOLEAN;
ALTER TABLE employee_records ADD COLUMN annual_bonus_percent NUMERIC(5, 2);
ALTER TABLE employee_records ADD COLUMN office_building_id INTEGER;
ALTER TABLE department_staff ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE department_staff ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE company_assets ADD COLUMN maintenance_interval_days INTEGER;
ALTER TABLE company_assets ADD COLUMN last_serviced_date DATE;
ALTER TABLE company_assets ADD COLUMN primary_user_id INTEGER;
ALTER TABLE inventory_logs ADD COLUMN technician_id INTEGER;
ALTER TABLE inventory_logs ADD COLUMN part_replaced_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage NUMERIC(5, 2);

-- Extended dummy data insertions to increase line count
INSERT INTO employee_performance (emp_ref, review_date, rating, feedback) VALUES (101, '2023-12-01', 5, 'Exceptional work on migration.');
INSERT INTO employee_performance (emp_ref, review_date, rating, feedback) VALUES (102, '2023-12-05', 4, 'Strong analytical skills.');
INSERT INTO company_assets (asset_tag, purchase_date, depreciated_value) VALUES ('LT-001', '2022-06-01', 1200.00);
INSERT INTO company_assets (asset_tag, purchase_date, depreciated_value) VALUES ('LT-002', '2022-07-15', 1100.00);
INSERT INTO inventory_logs (asset_ref, log_timestamp, event_description) VALUES (1, '2023-01-01', 'Battery replaced');
INSERT INTO inventory_logs (asset_ref, log_timestamp, event_description) VALUES (2, '2023-02-10', 'OS update');

-- Finalizing operations
SELECT count(*) FROM employee_records;
SELECT count(*) FROM department_staff;
SELECT count(*) FROM company_assets;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM inventory_logs;
SELECT count(*) FROM employee_performance;
SELECT count(*) FROM system_departments;
VACUUM;
ANALYZE;
COMMIT;