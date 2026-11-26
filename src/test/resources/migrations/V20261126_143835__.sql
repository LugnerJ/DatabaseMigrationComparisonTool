DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_roles;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE company_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    access_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    role_id INTEGER REFERENCES company_roles(role_id),
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);
INSERT INTO company_roles (role_id, role_name, access_level) VALUES (1, 'Admin', 10);
INSERT INTO company_roles (role_id, role_name, access_level) VALUES (2, 'Manager', 5);
INSERT INTO company_roles (role_id, role_name, access_level) VALUES (3, 'Analyst', 2);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (101, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (102, 'Marketing', 'London', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, role_id, dept_id) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000.00, 2, 101);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, role_id, dept_id) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 65000.00, 3, 102);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, hours_allocated) VALUES (5001, 1, 'Cloud Migration', 120);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, hours_allocated) VALUES (5002, 2, 'SEO Audit', 80);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT, INSERT ON project_assignments TO manager_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN building_code INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN performance_score INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN parking_spot_id INTEGER;
ALTER TABLE employees ADD COLUMN health_plan_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN phase_identifier VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN weekly_report_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN software_stack_used VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_audit_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN conference_room_count INTEGER;
ALTER TABLE departments ADD COLUMN is_profitable BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_product_line VARCHAR(50);
ALTER TABLE departments ADD COLUMN quarterly_tax_id VARCHAR(30);
ALTER TABLE departments ADD COLUMN inventory_count INTEGER;
ALTER TABLE company_roles ADD COLUMN permissions_mask INTEGER;
ALTER TABLE company_roles ADD COLUMN description TEXT;
ALTER TABLE company_roles ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE company_roles ADD COLUMN max_salary_cap NUMERIC(15, 2);
ALTER TABLE company_roles ADD COLUMN min_years_experience INTEGER;
ALTER TABLE company_roles ADD COLUMN training_required_hours INTEGER;
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 101;
UPDATE project_assignments SET priority_level = 1 WHERE hours_allocated > 100;
UPDATE departments SET budget = budget * 1.10 WHERE office_location = 'New York';
UPDATE company_roles SET description = 'Full administrative access' WHERE role_id = 1;
UPDATE company_roles SET description = 'Managerial oversight' WHERE role_id = 2;
UPDATE company_roles SET description = 'Data and research focus' WHERE role_id = 3;
INSERT INTO project_assignments (assignment_id, emp_id, project_name, hours_allocated) VALUES (5003, 1, 'Infrastructure Upgrade', 200);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, role_id, dept_id) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 55000.00, 3, 101);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (103, 'HR', 'Paris', 150000.00);
GRANT SELECT, UPDATE ON departments TO manager_user;
GRANT SELECT ON company_roles TO analyst_user;
REVOKE INSERT ON project_assignments FROM analyst_user;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE company_roles ALTER COLUMN role_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ALTER COLUMN is_billable SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN vacation_days_accrued SET DEFAULT 20;
ALTER TABLE employees ALTER COLUMN is_remote SET DEFAULT FALSE;
ALTER TABLE company_roles ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN client_contact_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_manager_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE departments ADD COLUMN founding_date DATE;
ALTER TABLE company_roles ADD COLUMN clearance_level INTEGER;
ALTER TABLE company_roles ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE company_roles ADD COLUMN is_contractor_role BOOLEAN DEFAULT FALSE;
ALTER TABLE company_roles ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE company_roles ADD COLUMN retirement_age_override INTEGER;