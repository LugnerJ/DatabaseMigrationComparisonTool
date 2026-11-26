DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code CHAR(5) UNIQUE,
    budget NUMERIC(15, 2),
    location_city VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    ssn_last_four CHAR(4),
    emergency_contact VARCHAR(100),
    blood_type VARCHAR(5),
    home_address TEXT,
    bio TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    role_description TEXT,
    allocation_percentage INTEGER
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON employee_details TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;
GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON project_assignments TO report_user;
INSERT INTO departments (dept_id, dept_name, dept_code, budget, location_city) VALUES (1, 'Engineering', 'ENG01', 500000.00, 'New York');
INSERT INTO departments (dept_id, dept_name, dept_code, budget, location_city) VALUES (2, 'Human Resources', 'HR001', 150000.00, 'Chicago');
INSERT INTO departments (dept_id, dept_name, dept_code, budget, location_city) VALUES (3, 'Marketing', 'MKT01', 250000.00, 'San Francisco');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 65000.00, 2);
INSERT INTO employee_details (detail_id, emp_id, ssn_last_four, emergency_contact, blood_type, home_address) VALUES (1, 101, '1234', 'John Smith', 'O+', '123 Maple St');
INSERT INTO employee_details (detail_id, emp_id, ssn_last_four, emergency_contact, blood_type, home_address) VALUES (2, 102, '5678', 'Sarah Jones', 'A-', '456 Oak Ave');
INSERT INTO employee_details (detail_id, emp_id, ssn_last_four, emergency_contact, blood_type, home_address) VALUES (3, 103, '9012', 'Lucy Brown', 'B+', '789 Pine Rd');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocation_percentage) VALUES (1, 101, 'Cloud Migration', '2023-01-01', '2023-12-31', 100);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocation_percentage) VALUES (2, 102, 'Internal Tools', '2023-02-01', '2023-08-01', 50);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocation_percentage) VALUES (3, 103, 'Recruitment Drive', '2023-04-01', '2023-10-01', 100);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN qualification_level VARCHAR(30);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN tax_id_masked VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN employment_status_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN exit_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating_last_year INTEGER;
ALTER TABLE employees ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN company_car_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_office_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN inventory_count INTEGER;
ALTER TABLE departments ADD COLUMN server_cluster_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_assignments ADD COLUMN client_contact_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN client_phone VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN technology_stack TEXT;
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN git_repository_url TEXT;
ALTER TABLE project_assignments ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN medical_notes TEXT;
ALTER TABLE employee_details ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN alumni_association_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN volunteer_activity_interest BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN gym_membership_number VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN favorite_lunch_spot VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN preferred_workspace_temp INTEGER;
ALTER TABLE employee_details ADD COLUMN emergency_contact_relation VARCHAR(50)