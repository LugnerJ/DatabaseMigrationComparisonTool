DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE office_locations (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    building_code VARCHAR(50),
    floor_number INT,
    is_active BOOLEAN DEFAULT TRUE,
    last_audited TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_id INT REFERENCES office_locations(location_id),
    budget_code VARCHAR(20),
    cost_center VARCHAR(20),
    headcount_limit INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    salary_grade INT,
    hire_date DATE,
    status VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE,
    office_id INT REFERENCES office_locations(location_id)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    task_name VARCHAR(255),
    priority INT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES employees(emp_id),
    complexity_score INT,
    completion_percentage INT,
    is_recurring BOOLEAN,
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    task_id INT REFERENCES tasks(task_id),
    role_description VARCHAR(255),
    hours_allocated INT,
    start_date DATE,
    end_date DATE,
    is_billable BOOLEAN,
    notes TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON office_locations TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;

GRANT SELECT ON office_locations TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN quality_rating INT;
ALTER TABLE tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE tasks ADD COLUMN dependency_id INT;
ALTER TABLE tasks ADD COLUMN created_by INT;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(50);
ALTER TABLE tasks ADD COLUMN target_group VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN phase_id INT;
ALTER TABLE project_assignments ADD COLUMN actual_hours INT;
ALTER TABLE project_assignments ADD COLUMN resource_cost NUMERIC(15,2);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approved_by INT;
ALTER TABLE project_assignments ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN submission_date DATE;
ALTER TABLE project_assignments ADD COLUMN modification_history TEXT;
ALTER TABLE project_assignments ADD COLUMN priority_override INT;
ALTER TABLE office_locations ADD COLUMN latitude NUMERIC(10,8);
ALTER TABLE office_locations ADD COLUMN longitude NUMERIC(11,8);
ALTER TABLE office_locations ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN country VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN square_footage INT;
ALTER TABLE office_locations ADD COLUMN capacity INT;
ALTER TABLE office_locations ADD COLUMN has_parking BOOLEAN;
ALTER TABLE office_locations ADD COLUMN has_cafeteria BOOLEAN;
ALTER TABLE office_locations ADD COLUMN security_level INT;
ALTER TABLE office_locations ADD COLUMN internal_phone_prefix VARCHAR(10);
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE departments ADD COLUMN function_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN profit_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INT;
ALTER TABLE departments ADD COLUMN reporting_manager_id INT;
ALTER TABLE departments ADD COLUMN objective_statement TEXT;
ALTER TABLE departments ADD COLUMN target_market VARCHAR(255);
ALTER TABLE departments ADD COLUMN sustainability_score INT;