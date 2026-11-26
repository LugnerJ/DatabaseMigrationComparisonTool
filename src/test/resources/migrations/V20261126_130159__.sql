DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS staff_auditor;
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE company_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    acquisition_date DATE,
    warranty_expiry DATE
);
CREATE TABLE employee_performance_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    manager_id INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES company_projects(project_id),
    role_assigned VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);
GRANT SELECT ON departments TO hr_manager;
GRANT SELECT ON employees TO hr_manager;
GRANT INSERT ON employee_performance_logs TO hr_manager;
GRANT SELECT ON company_projects TO staff_auditor;
GRANT SELECT ON project_assignments TO staff_auditor;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building C', 150000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 88000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000, 'Active');
INSERT INTO company_projects (project_name, start_date, end_date, priority_level) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1);
INSERT INTO company_projects (project_name, start_date, end_date, priority_level) VALUES ('Web Redesign', '2024-03-01', '2024-06-01', 2);
INSERT INTO project_assignments (employee_id, project_id, role_assigned) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_assigned) VALUES (2, 1, 'Backend Dev');
INSERT INTO project_assignments (employee_id, project_id, role_assigned) VALUES (3, 2, 'Designer');
INSERT INTO department_resources (department_id, resource_name, acquisition_date, warranty_expiry) VALUES (1, 'Server Rack 01', '2023-01-10', '2026-01-10');
INSERT INTO department_resources (department_id, resource_name, acquisition_date, warranty_expiry) VALUES (1, 'Development Laptop', '2023-05-20', '2025-05-20');
INSERT INTO department_resources (department_id, resource_name, acquisition_date, warranty_expiry) VALUES (2, 'Printer Laser Pro', '2022-11-15', '2024-11-15');
INSERT INTO employee_performance_logs (employee_id, review_date, rating, comments, manager_id) VALUES (1, '2024-01-15', 5, 'Exceptional performance', 99);
INSERT INTO employee_performance_logs (employee_id, review_date, rating, comments, manager_id) VALUES (2, '2024-01-15', 4, 'Strong contributions', 99);
INSERT INTO employee_performance_logs (employee_id, review_date, rating, comments, manager_id) VALUES (3, '2024-02-01', 5, 'Very creative', 88);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN active_status_date DATE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE company_projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE employee_performance_logs ADD COLUMN reviewer_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(500);
ALTER TABLE company_projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(500);
ALTER TABLE department_resources ALTER COLUMN resource_name SET DATA TYPE VARCHAR(500);
ALTER TABLE employee_performance_logs ALTER COLUMN comments SET DATA TYPE VARCHAR(2000);
ALTER TABLE project_assignments ALTER COLUMN role_assigned SET DATA TYPE VARCHAR(200);
ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE departments RENAME TO corporate_units;
ALTER TABLE corporate_units RENAME COLUMN budget TO annual_budget;
ALTER TABLE staff_directory RENAME COLUMN hire_date TO employment_start_date;
ALTER TABLE staff_directory RENAME COLUMN salary TO current_salary;
ALTER TABLE company_projects RENAME COLUMN project_name TO official_project_title;
ALTER TABLE project_assignments RENAME COLUMN role_assigned TO functional_role;
ALTER TABLE staff_directory ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_directory ADD COLUMN office_building_floor INTEGER;
ALTER TABLE staff_directory ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE staff_directory ADD COLUMN internal_skype_id VARCHAR(100);
ALTER TABLE staff_directory ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE corporate_units ADD COLUMN region_code VARCHAR(10);
ALTER TABLE corporate_units ADD COLUMN accounting_code VARCHAR(20);
ALTER TABLE corporate_units ADD COLUMN head_count_limit INTEGER;
ALTER TABLE corporate_units ADD COLUMN facility_manager VARCHAR(200);
ALTER TABLE corporate_units ADD COLUMN security_level INTEGER;
ALTER TABLE company_projects ADD COLUMN total_budget_allocated NUMERIC(15,2);
ALTER TABLE company_projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE company_projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE company_projects ADD COLUMN vendor_reference_id VARCHAR(100);
ALTER TABLE company_projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE employee_performance_logs ADD COLUMN is_signed_by_employee BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance_logs ADD COLUMN training_recommendation_id INTEGER;
ALTER TABLE employee_performance_logs ADD COLUMN next_review_due_date DATE;
ALTER TABLE employee_performance_logs ADD COLUMN peer_review_score INTEGER;
ALTER TABLE employee_performance_logs ADD COLUMN session_duration_minutes INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_start_date DATE;
ALTER TABLE project_assignments ADD COLUMN assignment_end_date DATE;
ALTER TABLE project_assignments ADD COLUMN supervisor_approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN reporting_frequency_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_milestone_target VARCHAR(200);