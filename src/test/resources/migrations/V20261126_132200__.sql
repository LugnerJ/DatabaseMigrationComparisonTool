DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    established_date DATE,
    department_head VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(id),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    project_code VARCHAR(50),
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_id INTEGER REFERENCES tasks(id),
    role_description TEXT,
    allocated_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_primary BOOLEAN,
    billing_rate NUMERIC(10, 2),
    internal_notes TEXT
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (name, budget, location, established_date, department_head, office_code) 
VALUES ('Engineering', 500000.00, 'New York', '2020-01-01', 'Alice Smith', 'ENG01');
INSERT INTO departments (name, budget, location, established_date, department_head, office_code) 
VALUES ('Marketing', 250000.00, 'San Francisco', '2021-03-15', 'Bob Jones', 'MKT01');
INSERT INTO departments (name, budget, location, established_date, department_head, office_code) 
VALUES ('Human Resources', 150000.00, 'Chicago', '2019-07-20', 'Charlie Brown', 'HR01');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2022-02-01', 95000.00, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2022-05-10', 98000.00, 'Lead Architect');

INSERT INTO tasks (title, description, assigned_to, due_date, status, priority, estimated_hours) 
VALUES ('Database Migration', 'Migrate production database to PostgreSQL 16', 1, '2024-12-31', 'In Progress', 1, 40.00);
INSERT INTO tasks (title, description, assigned_to, due_date, status, priority, estimated_hours) 
VALUES ('Refactor Auth Module', 'Clean up authentication service code', 2, '2024-11-15', 'Pending', 2, 80.00);

INSERT INTO project_assignments (employee_id, task_id, role_description, allocated_percentage, start_date, is_primary, billing_rate) 
VALUES (1, 1, 'Lead Migration Engineer', 100, '2024-10-01', TRUE, 150.00);
INSERT INTO project_assignments (employee_id, task_id, role_description, allocated_percentage, start_date, is_primary, billing_rate) 
VALUES (2, 2, 'Code Reviewer', 50, '2024-10-05', FALSE, 200.00);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER DEFAULT 20;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN social_security_last_four VARCHAR(4);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN travel_percentage INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN pension_fund_id INTEGER;
ALTER TABLE employees ADD COLUMN payroll_bank_account VARCHAR(30);
ALTER TABLE employees ADD COLUMN internal_skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN hardware_provisioned BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN company_car_issued BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE employees ADD COLUMN medical_clearance_date DATE;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE tasks ADD COLUMN version_number INTEGER;
ALTER TABLE tasks ADD COLUMN qa_approver_id INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN log_file_path VARCHAR(500);
ALTER TABLE tasks ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN commit_hash VARCHAR(64);
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN is_automated BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN testing_framework VARCHAR(50);
ALTER TABLE tasks ADD COLUMN build_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN last_test_run TIMESTAMP;
ALTER TABLE tasks ADD COLUMN coverage_percentage NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN vendor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN gl_account_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN tax_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN currency_type VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN overhead_multiplier NUMERIC(4, 2);
ALTER TABLE project_assignments ADD COLUMN profit_margin NUMERIC(4, 2);
ALTER TABLE project_assignments ADD COLUMN discount_applied NUMERIC(4, 2);
ALTER TABLE project_assignments ADD COLUMN work_order_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN service_level_agreement_ref VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN client_contact_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN training_required_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN equipment_loaned_ids VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_id INTEGER;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN country_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_shared_service BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN billing_method VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_end_month INTEGER;
ALTER TABLE departments ADD COLUMN board_representative VARCHAR(100);
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN compliance_officer VARCHAR(100);
ALTER TABLE departments ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN sustainability_goals VARCHAR(500);
ALTER TABLE departments ADD COLUMN annual_reporting_date DATE;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN social_media_handle VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_wiki_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN project_management_tool_id INTEGER;