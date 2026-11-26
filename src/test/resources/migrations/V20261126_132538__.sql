DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_assets;
DROP TABLE IF EXISTS department_records;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS auditor_user;
CREATE TABLE department_records (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE department_assets (
    asset_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES department_records(id),
    asset_description TEXT,
    acquisition_date DATE,
    depreciated_value NUMERIC(15, 2),
    maintenance_interval_days INTEGER
);
CREATE TABLE employee_records (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_grade INTEGER,
    dept_id INTEGER REFERENCES department_records(id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    project_title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON department_records TO manager_user;
GRANT SELECT, INSERT, UPDATE ON department_assets TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_records TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON department_records TO auditor_user;
GRANT SELECT ON department_assets TO auditor_user;
GRANT SELECT ON employee_records TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;
INSERT INTO department_records (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO department_records (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO department_assets (dept_id, asset_description, acquisition_date, depreciated_value, maintenance_interval_days) VALUES (1, 'Server Rack 01', '2023-01-15', 45000.00, 30);
INSERT INTO department_assets (dept_id, asset_description, acquisition_date, depreciated_value, maintenance_interval_days) VALUES (2, 'Marketing Display Unit', '2023-02-20', 12000.00, 90);
INSERT INTO employee_records (first_name, last_name, email_address, hire_date, salary_grade, dept_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2022-06-01', 5, 1);
INSERT INTO employee_records (first_name, last_name, email_address, hire_date, salary_grade, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2022-07-15', 4, 2);
INSERT INTO project_assignments (emp_id, project_title, start_date, end_date, priority_level) VALUES (1, 'Data Migration Phase 1', '2023-09-01', '2024-03-01', 1);
INSERT INTO project_assignments (emp_id, project_title, start_date, end_date, priority_level) VALUES (2, 'Social Media Campaign', '2023-10-01', '2024-01-01', 2);
ALTER TABLE department_records ADD COLUMN regional_headquarters VARCHAR(100);
ALTER TABLE department_records ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE department_records ADD COLUMN security_level INTEGER;
ALTER TABLE department_records ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE department_records ADD COLUMN external_contact_email VARCHAR(255);
ALTER TABLE department_assets ADD COLUMN asset_serial_number VARCHAR(100);
ALTER TABLE department_assets ADD COLUMN asset_status VARCHAR(50);
ALTER TABLE department_assets ADD COLUMN last_serviced_date DATE;
ALTER TABLE department_assets ADD COLUMN insurance_provider VARCHAR(255);
ALTER TABLE department_assets ADD COLUMN insurance_policy_number VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN home_address TEXT;
ALTER TABLE employee_records ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN social_security_identifier VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote_compatible BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN client_identifier VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_budget_cap NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN project_lead_manager VARCHAR(255);
UPDATE department_records SET regional_headquarters = 'North Hub', operating_hours = '09:00-17:00', security_level = 3, internal_code = 'ENG-001', external_contact_email = 'eng-support@company.com' WHERE department_name = 'Engineering';
UPDATE department_records SET regional_headquarters = 'South Hub', operating_hours = '10:00-18:00', security_level = 2, internal_code = 'MKT-001', external_contact_email = 'mkt-support@company.com' WHERE department_name = 'Marketing';
UPDATE department_assets SET asset_status = 'Operational', last_serviced_date = '2023-10-10' WHERE asset_id = 1;
UPDATE department_assets SET asset_status = 'Maintenance', last_serviced_date = '2023-11-05' WHERE asset_id = 2;
UPDATE employee_records SET middle_name = 'Middle', home_address = '123 Main St', emergency_contact_name = 'Jane Doe', emergency_contact_phone = '555-0101' WHERE emp_id = 1;
UPDATE employee_records SET middle_name = 'Grace', home_address = '456 Oak Ave', emergency_contact_name = 'Robert Smith', emergency_contact_phone = '555-0102' WHERE emp_id = 2;
UPDATE project_assignments SET milestone_count = 5, is_remote_compatible = TRUE, client_identifier = 'CLIENT-A', project_budget_cap = 100000.00, project_lead_manager = 'Alice Boss' WHERE assignment_id = 1;
UPDATE project_assignments SET milestone_count = 3, is_remote_compatible = FALSE, client_identifier = 'CLIENT-B', project_budget_cap = 50000.00, project_lead_manager = 'Bob Leader' WHERE assignment_id = 2;