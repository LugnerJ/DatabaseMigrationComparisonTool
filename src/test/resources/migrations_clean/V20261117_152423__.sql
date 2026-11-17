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
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE department_assets (
    asset_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    asset_name VARCHAR(255),
    purchase_date DATE,
    value INTEGER
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    target_id INTEGER,
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER
);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_assets TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON department_assets TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Building C');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 105000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2019-11-05', 80000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'White', 'bob.white@corp.com', 3, '2022-06-10', 75000);

INSERT INTO department_assets (department_id, asset_name, purchase_date, value) VALUES (1, 'Server Rack 1', '2020-02-01', 15000);
INSERT INTO department_assets (department_id, asset_name, purchase_date, value) VALUES (1, 'Development Workstation', '2020-05-10', 2500);
INSERT INTO department_assets (department_id, asset_name, purchase_date, value) VALUES (2, 'Office Furniture Set', '2019-12-01', 5000);

INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (1, '2023-01-10', 5, 'Excellent performance');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (2, '2023-01-10', 4, 'Very good work');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (3, '2023-01-10', 3, 'Meets expectations');

INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, hours_allocated) VALUES (1, 'Cloud Migration', '2023-02-01', '2023-12-31', 500);
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, hours_allocated) VALUES (2, 'API Refactoring', '2023-03-01', '2023-09-01', 300);
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, hours_allocated) VALUES (4, 'Social Media Campaign', '2023-04-01', '2023-10-01', 400);

INSERT INTO audit_logs (action_type, table_name, target_id, performed_by) VALUES ('INSERT', 'departments', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, target_id, performed_by) VALUES ('INSERT', 'employees', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, target_id, performed_by) VALUES ('INSERT', 'employees', 2, 'admin');
INSERT INTO audit_logs (action_type, table_name, target_id, performed_by) VALUES ('INSERT', 'employees', 3, 'admin');
INSERT INTO audit_logs (action_type, table_name, target_id, performed_by) VALUES ('INSERT', 'employees', 4, 'admin');
INSERT INTO audit_logs (action_type, table_name, target_id, performed_by) VALUES ('INSERT', 'department_assets', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, target_id, performed_by) VALUES ('INSERT', 'department_assets', 2, 'admin');
INSERT INTO audit_logs (action_type, table_name, target_id, performed_by) VALUES ('INSERT', 'department_assets', 3, 'admin');
INSERT INTO audit_logs (action_type, table_name, target_id, performed_by) VALUES ('INSERT', 'employee_performance', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, target_id, performed_by) VALUES ('INSERT', 'employee_performance', 2, 'admin');
INSERT INTO audit_logs (action_type, table_name, target_id, performed_by) VALUES ('INSERT', 'employee_performance', 3, 'admin');
INSERT INTO audit_logs (action_type, table_name, target_id, performed_by) VALUES ('INSERT', 'project_assignments', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, target_id, performed_by) VALUES ('INSERT', 'project_assignments', 2, 'admin');
INSERT INTO audit_logs (action_type, table_name, target_id, performed_by) VALUES ('INSERT', 'project_assignments', 3, 'admin');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN child_count INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN military_service BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN head_office_address TEXT;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;