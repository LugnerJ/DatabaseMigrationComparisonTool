DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_branches;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE TABLE company_branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    established_date DATE
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    branch_id INT REFERENCES company_branches(branch_id),
    budget NUMERIC(15, 2)
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INT REFERENCES departments(dept_id)
);
CREATE TABLE employee_details (
    emp_id INT PRIMARY KEY REFERENCES employees(emp_id),
    address VARCHAR(255),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(100)
);
CREATE TABLE employee_performance (
    review_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    review_date DATE,
    rating INT,
    manager_comment TEXT
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    role VARCHAR(50)
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_details TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT ON project_assignments TO project_lead;
GRANT SELECT ON employees TO project_lead;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary INT;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE company_branches ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE company_branches ADD COLUMN square_footage INT;
ALTER TABLE company_branches ADD COLUMN rental_cost INT;
ALTER TABLE employee_performance ADD COLUMN peer_feedback TEXT;
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE employee_performance ADD COLUMN improvement_areas TEXT;
ALTER TABLE project_assignments ADD COLUMN priority_level INT;
ALTER TABLE project_assignments ADD COLUMN billable_hours INT;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
INSERT INTO company_branches VALUES (1, 'Main HQ', 'New York', '2000-01-01', 'Alice Smith', 5000, 20000);
INSERT INTO departments VALUES (10, 'Engineering', 1, 500000, 'ENG', 2, 'Bob Jones');
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@company.com', '2020-05-15', 10, 'A', 90000, TRUE);
INSERT INTO employee_details VALUES (101, '123 Main St', '555-0101', 'Jane Doe');
INSERT INTO employee_performance VALUES (1, 101, '2023-12-01', 5, 'Exemplary', 'Great teamwork', 'Consistent', 'None');
INSERT INTO project_assignments VALUES (500, 101, 'Migration V1', '2024-01-01', '2024-12-31', 'Lead', 1, 160, 'Global Corp');
ALTER TABLE employees ADD COLUMN department_manager_id INT;
ALTER TABLE employees ADD COLUMN building_access_code INT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE company_branches ADD COLUMN parking_spaces INT;
ALTER TABLE company_branches ADD COLUMN has_cafeteria BOOLEAN;
ALTER TABLE company_branches ADD COLUMN security_level INT;
ALTER TABLE employee_performance ADD COLUMN bonus_percentage INT;
ALTER TABLE employee_performance ADD COLUMN disciplinary_record BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN training_hours_completed INT;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN budget_allocation INT;