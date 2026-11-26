DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    floor_number INTEGER
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER,
    salary INTEGER,
    status VARCHAR(20),
    phone_number VARCHAR(20),
    date_of_birth DATE
);
CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    ssn_last_four CHAR(4),
    last_review_score INTEGER,
    certification_level VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER,
    role_title VARCHAR(50),
    priority_level INTEGER,
    is_active BOOLEAN,
    notes TEXT
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON employee_details TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
INSERT INTO departments (department_id, department_name, location, budget, manager_name, floor_number) 
VALUES (1, 'Engineering', 'Building A', 500000.00, 'Alice Smith', 2);
INSERT INTO departments (department_id, department_name, location, budget, manager_name, floor_number) 
VALUES (2, 'Human Resources', 'Building B', 150000.00, 'Bob Jones', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, status, phone_number, date_of_birth) 
VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2022-01-15', 1, 85000, 'Active', '555-0101', '1990-05-20');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, status, phone_number, date_of_birth) 
VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1, 92000, 'Active', '555-0102', '1988-11-12');
INSERT INTO employee_details (detail_id, employee_id, emergency_contact_name, emergency_contact_phone, address_line1, city, zip_code, ssn_last_four, last_review_score, certification_level) 
VALUES (1, 101, 'Mary Doe', '555-9999', '123 Maple St', 'New York', '10001', '1234', 95, 'Senior');
INSERT INTO employee_details (detail_id, employee_id, emergency_contact_name, emergency_contact_phone, address_line1, city, zip_code, ssn_last_four, last_review_score, certification_level) 
VALUES (2, 102, 'Peter Smith', '555-8888', '456 Oak Ave', 'Jersey City', '07302', '5678', 98, 'Expert');
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, hours_allocated, role_title, priority_level, is_active, notes) 
VALUES (5001, 101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1000, 'Developer', 1, TRUE, 'High priority project');
INSERT INTO project_assignments (assignment_id, employee_id, project_name, start_date, end_date, hours_allocated, role_title, priority_level, is_active, notes) 
VALUES (5002, 102, 'Security Audit', '2023-06-01', '2023-09-01', 500, 'Lead Architect', 1, TRUE, 'Compliance check');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employee_details ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE project_assignments ADD COLUMN risk_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_expiry_date DATE;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employee_details ADD COLUMN hobby_list TEXT;
ALTER TABLE employee_details ADD COLUMN emergency_address TEXT;
ALTER TABLE project_assignments ADD COLUMN project_manager_email VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN vacation_balance_hours INTEGER;
ALTER TABLE employees ADD COLUMN sick_leave_balance_hours INTEGER;
ALTER TABLE employee_details ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN documentation_url TEXT;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN current_shift VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_access BOOLEAN;
ALTER TABLE employee_details ADD COLUMN health_insurance_provider VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN life_insurance_beneficiary VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hardware_requirements TEXT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN sustainability_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN latency_tolerance_ms INTEGER;
ALTER TABLE departments ADD COLUMN energy_consumption_kwh NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN cleaning_schedule VARCHAR(100);
ALTER TABLE employees ADD COLUMN biometric_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employee_details ADD COLUMN social_media_handle VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN uptime_requirement_percent NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN fire_safety_rating VARCHAR(10);
ALTER TABLE departments ADD COLUMN renovation_year INTEGER;
ALTER TABLE employees ADD COLUMN remote_address_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_notification_preference VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN compliance_standard VARCHAR(50)