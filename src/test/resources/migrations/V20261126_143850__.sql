DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_budgets;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INT REFERENCES departments(department_id),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(employee_id),
    priority_level INT
);

CREATE TABLE project_budgets (
    budget_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    allocated_amount NUMERIC(15, 2),
    fiscal_year INT,
    description TEXT
);

CREATE TABLE employee_assignments (
    assignment_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    role_description VARCHAR(200),
    hours_allocated INT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    assigned_to INT REFERENCES employees(employee_id),
    is_completed BOOLEAN
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_budgets TO analyst_user;
GRANT SELECT ON employee_assignments TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT ALL PRIVILEGES ON TABLE departments TO manager_user;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_user;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_user;
GRANT ALL PRIVILEGES ON TABLE project_budgets TO manager_user;
GRANT ALL PRIVILEGES ON TABLE employee_assignments TO manager_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_user;

INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (1, 'Engineering', 'US-NY', 5000000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (2, 'Marketing', 'US-CA', 2000000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (3, 'HR', 'US-TX', 1000000.00);

INSERT INTO employees (employee_id, first_name, last_name, department_id, email, hire_date, salary, status) VALUES (101, 'John', 'Doe', 1, 'john.doe@corp.com', '2020-01-15', 95000.00, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, department_id, email, hire_date, salary, status) VALUES (102, 'Jane', 'Smith', 1, 'jane.smith@corp.com', '2021-03-22', 105000.00, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, department_id, email, hire_date, salary, status) VALUES (103, 'Alice', 'Brown', 2, 'alice.brown@corp.com', '2019-11-10', 88000.00, 'Active');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 102, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (502, 'Brand Refresh', '2023-06-01', '2023-09-01', 103, 2);

INSERT INTO project_budgets (budget_id, project_id, allocated_amount, fiscal_year, description) VALUES (9001, 501, 250000.00, 2023, 'Infrastructure costs');
INSERT INTO project_budgets (budget_id, project_id, allocated_amount, fiscal_year, description) VALUES (9002, 502, 50000.00, 2023, 'Design agency fees');

INSERT INTO employee_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (1001, 101, 501, 'Lead Developer', 40);
INSERT INTO employee_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (1002, 102, 501, 'Project Manager', 20);

INSERT INTO project_tasks (task_id, project_id, task_name, due_date, assigned_to, is_completed) VALUES (8001, 501, 'Database Schema Design', '2023-02-01', 101, TRUE);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, assigned_to, is_completed) VALUES (8002, 501, 'Security Review', '2023-03-15', 102, FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INT REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employee_assignments ADD COLUMN start_date DATE;
ALTER TABLE employee_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_budgets ADD COLUMN currency VARCHAR(3);
ALTER TABLE project_budgets ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN kpi_target VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_actual INT;
ALTER TABLE employee_assignments ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employee_assignments ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE project_budgets ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_budgets ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_count_target INT;
ALTER TABLE departments ADD COLUMN office_floor INT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN direct_manager_id INT;
ALTER TABLE projects ADD COLUMN sponsor_id INT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN business_value_score INT;
ALTER TABLE project_tasks ADD COLUMN complexity_level INT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE employee_assignments ADD COLUMN remote_work_eligible BOOLEAN;
ALTER TABLE employee_assignments ADD COLUMN language_requirement VARCHAR(50);
ALTER TABLE project_budgets ADD COLUMN account_code VARCHAR(50);
ALTER TABLE project_budgets ADD COLUMN invoice_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_manager_id INT;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_template_id INT;
ALTER TABLE projects ADD COLUMN access_control_list VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN created_by INT;
ALTER TABLE project_tasks ADD COLUMN updated_by INT;
ALTER TABLE employee_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employee_assignments ADD COLUMN equipment_needs TEXT;
ALTER TABLE project_budgets ADD COLUMN tax_rate NUMERIC(5, 2);
ALTER TABLE project_budgets ADD COLUMN net_amount NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN anniversary_date DATE;
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN escalation_contact_id INT;
ALTER TABLE employee_assignments ADD COLUMN performance_goals TEXT;
ALTER TABLE employee_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE project_budgets ADD COLUMN bank_account_ref VARCHAR(50);
ALTER TABLE project_budgets ADD COLUMN transaction_ref VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN driver_license_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_id INT;
ALTER TABLE projects ADD COLUMN contract_id INT;
ALTER TABLE project_tasks ADD COLUMN quality_score INT;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INT;
ALTER TABLE employee_assignments ADD COLUMN team_lead_id INT;
ALTER TABLE employee_assignments ADD COLUMN security_clearance_id INT;
ALTER TABLE project_budgets ADD COLUMN original_currency VARCHAR(3);
ALTER TABLE project_budgets ADD COLUMN exchange_rate NUMERIC(10, 4);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE employees ADD COLUMN professional_bio TEXT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN geo_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN approval_by INT;
ALTER TABLE employee_assignments ADD COLUMN availability_percent INT;
ALTER TABLE employee_assignments ADD COLUMN contract_end_date DATE;
ALTER TABLE project_budgets ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_budgets ADD COLUMN project_phase VARCHAR(50)