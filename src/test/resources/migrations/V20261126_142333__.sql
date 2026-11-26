DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;

CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(255) NOT NULL,
    role_description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    manager_id INTEGER,
    budget_limit DECIMAL(15, 2),
    location_city VARCHAR(100),
    established_date DATE,
    internal_email VARCHAR(255),
    cost_center_id VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary DECIMAL(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id),
    status_code VARCHAR(20),
    termination_date DATE,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    billing_rate DECIMAL(10, 2),
    is_billable BOOLEAN DEFAULT TRUE,
    notes TEXT,
    allocated_hours INTEGER,
    phase_code VARCHAR(10)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON roles TO application_user;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;

GRANT SELECT ON roles TO read_only_user;
GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employees TO read_only_user;
GRANT SELECT ON project_assignments TO read_only_user;

INSERT INTO roles (role_id, role_name, role_description, access_level, department_code) VALUES (1, 'Admin', 'Full System Access', 10, 'ADM');
INSERT INTO roles (role_id, role_name, role_description, access_level, department_code) VALUES (2, 'Developer', 'Code and Deployment', 5, 'ENG');
INSERT INTO roles (role_id, role_name, role_description, access_level, department_code) VALUES (3, 'Analyst', 'Reporting and Data', 3, 'FIN');

INSERT INTO departments (dept_id, dept_name, budget_limit, location_city, established_date) VALUES (101, 'Engineering', 5000000.00, 'New York', '2020-01-15');
INSERT INTO departments (dept_id, dept_name, budget_limit, location_city, established_date) VALUES (102, 'Finance', 2500000.00, 'Chicago', '2019-06-01');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, role_id) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2021-03-10', 85000.00, 101, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, role_id) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2022-01-20', 92000.00, 101, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, role_id) VALUES (3, 'Bob', 'Brown', 'bob.brown@corp.com', '2020-11-05', 78000.00, 102, 3);

INSERT INTO project_assignments (emp_id, project_name, start_date, billing_rate, allocated_hours) VALUES (1, 'Cloud Migration', '2023-01-01', 150.00, 40);
INSERT INTO project_assignments (emp_id, project_name, start_date, billing_rate, allocated_hours) VALUES (2, 'AI Initiative', '2023-02-15', 200.00, 35);
INSERT INTO project_assignments (emp_id, project_name, start_date, billing_rate, allocated_hours) VALUES (3, 'Audit 2023', '2023-04-01', 120.00, 20);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_working_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN cafeteria_access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_mobile_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN zoom_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN jira_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN confluence_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN training_certifications TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN home_office_stipend_received BOOLEAN;
ALTER TABLE employees ADD COLUMN equipment_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN dental_insurance_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN vision_insurance_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN life_insurance_beneficiary VARCHAR(255);
ALTER TABLE employees ADD COLUMN salary_review_date DATE;
ALTER TABLE employees ADD COLUMN bonus_percentage DECIMAL(5,2);
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;