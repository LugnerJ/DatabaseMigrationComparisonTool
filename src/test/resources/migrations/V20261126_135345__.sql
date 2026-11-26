DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    middle_name VARCHAR(100),
    social_security_number VARCHAR(20),
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(50),
    date_of_birth DATE,
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    job_title VARCHAR(100),
    years_of_experience INTEGER DEFAULT 0
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    office_location VARCHAR(200),
    budget_allocation NUMERIC(15, 2),
    head_of_department_id INTEGER REFERENCES employees(employee_id),
    established_date DATE,
    internal_code VARCHAR(50) UNIQUE
);

CREATE TABLE department_employees (
    assignment_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    start_date DATE,
    end_date DATE,
    is_primary BOOLEAN DEFAULT TRUE
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(200),
    quantity INTEGER DEFAULT 1,
    purchase_date DATE,
    depreciation_rate NUMERIC(5, 2),
    serial_number VARCHAR(100)
);

CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_title VARCHAR(255),
    description TEXT,
    priority_level INTEGER,
    assigned_date DATE,
    deadline_date DATE,
    status VARCHAR(50),
    completion_percentage INTEGER DEFAULT 0
);

CREATE TABLE project_assignments (
    project_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES employee_tasks(task_id),
    project_name VARCHAR(255),
    budget_approved NUMERIC(15, 2),
    client_name VARCHAR(255),
    contract_start_date DATE,
    contract_end_date DATE,
    is_external BOOLEAN DEFAULT FALSE,
    project_manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON department_employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON department_resources TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT manager_role TO analyst_user;

INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15');
INSERT INTO departments (department_name, internal_code) VALUES ('Engineering', 'ENG001');
INSERT INTO department_employees (department_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO employee_tasks (employee_id, task_title, priority_level) VALUES (1, 'Optimize Database', 1);
INSERT INTO project_assignments (task_id, project_name, budget_approved) VALUES (1, 'Data Migration', 50000.00);

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN department_assignment_date DATE;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN routing_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN retirement_plan_enrollment BOOLEAN;
ALTER TABLE employees ADD COLUMN healthcare_plan_id INTEGER;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN diet_restrictions TEXT;
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size NUMERIC(4,1);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN link_to_portfolio TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN military_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE employees ADD COLUMN diversity_category VARCHAR(100);
ALTER TABLE employees ADD COLUMN accessibility_needs TEXT;
ALTER TABLE employees ADD COLUMN remote_equipment_list TEXT;
ALTER TABLE employees ADD COLUMN company_car_id INTEGER;
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN key_card_access_level INTEGER;