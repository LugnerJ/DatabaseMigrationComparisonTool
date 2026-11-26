DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    budget_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    priority SMALLINT,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    hours_logged INTEGER,
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON project_tasks TO manager_role;
GRANT SELECT ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building_number INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN yearly_performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN biometric_id_reference VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_car_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN dietary_restriction_code INTEGER;
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(30);
ALTER TABLE employees ADD COLUMN medical_insurance_provider VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(50);
ALTER TABLE employees ADD COLUMN citizenship_country VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN total_overtime_hours INTEGER;
ALTER TABLE employees ADD COLUMN last_salary_review_date DATE;
ALTER TABLE employees ADD COLUMN mentor_employee_id INTEGER;
ALTER TABLE employees ADD COLUMN work_anniversary_date DATE;
ALTER TABLE employees ADD COLUMN has_company_phone BOOLEAN;
ALTER TABLE employees ADD COLUMN company_phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN desk_location_coordinate_x INTEGER;
ALTER TABLE employees ADD COLUMN desk_location_coordinate_y INTEGER;
ALTER TABLE employees ADD COLUMN keycard_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN previous_employer_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN union_membership_id VARCHAR(30);
ALTER TABLE employees ADD COLUMN academic_degree_title VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN home_address_street VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address_city VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address_zipcode VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(30);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(34);
ALTER TABLE employees ADD COLUMN bank_swift_code VARCHAR(11);
ALTER TABLE employees ADD COLUMN employee_status_label VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN marital_status_code INTEGER;
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE employees ADD COLUMN professional_certification_list TEXT;