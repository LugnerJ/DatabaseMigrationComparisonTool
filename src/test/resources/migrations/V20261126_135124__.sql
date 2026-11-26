DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    employment_type VARCHAR(20) DEFAULT 'FULL_TIME'
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'PLANNING'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Finance', 'Building C', 300000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Human Resources', 'Building A', 150000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Research', 'Building D', 800000.00);

INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Alice', 'Smith', 'alice.s@corp.com', 85000.00, 1, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Bob', 'Jones', 'bob.j@corp.com', 72000.00, 1, 'Developer');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Charlie', 'Brown', 'charlie.b@corp.com', 65000.00, 2, 'Analyst');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Diana', 'Prince', 'diana.p@corp.com', 95000.00, 3, 'Accountant');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Edward', 'Norton', 'edward.n@corp.com', 55000.00, 4, 'Recruiter');

INSERT INTO projects (proj_name, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'IN_PROGRESS');
INSERT INTO projects (proj_name, start_date, end_date, manager_id, status) VALUES ('Q4 Marketing', '2023-09-01', '2023-11-30', 2, 'PLANNED');
INSERT INTO projects (proj_name, start_date, end_date, manager_id, status) VALUES ('Tax Audit', '2023-10-01', '2024-01-15', 4, 'IN_PROGRESS');

INSERT INTO project_tasks (proj_id, task_description, priority, assigned_to, deadline) VALUES (1, 'Design Architecture', 1, 1, '2023-03-01 17:00:00+00');
INSERT INTO project_tasks (proj_id, task_description, priority, assigned_to, deadline) VALUES (1, 'Implement API', 2, 2, '2023-05-01 17:00:00+00');
INSERT INTO project_tasks (proj_id, task_description, priority, assigned_to, deadline) VALUES (2, 'Campaign Strategy', 1, 3, '2023-09-15 17:00:00+00');
INSERT INTO project_tasks (proj_id, task_description, priority, assigned_to, deadline) VALUES (3, 'Collect Receipts', 1, 4, '2023-11-01 17:00:00+00');

INSERT INTO project_assignments (proj_id, emp_id, role_name, hours_allocated) VALUES (1, 1, 'Lead', 120);
INSERT INTO project_assignments (proj_id, emp_id, role_name, hours_allocated) VALUES (1, 2, 'Contributor', 200);
INSERT INTO project_assignments (proj_id, emp_id, role_name, hours_allocated) VALUES (2, 3, 'Manager', 80);
INSERT INTO project_assignments (proj_id, emp_id, role_name, hours_allocated) VALUES (3, 4, 'Lead', 150);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_work_allowance NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN vehicle_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN quality_assurance_lead INTEGER;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN requirements_doc_link TEXT;
ALTER TABLE projects ADD COLUMN testing_server_url TEXT;
ALTER TABLE projects ADD COLUMN production_server_url TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN deployment_frequency_target VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_coverage_percent INTEGER;
ALTER TABLE projects ADD COLUMN security_review_required BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_date DATE;
ALTER TABLE projects ADD COLUMN next_review_date DATE;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(150);
ALTER TABLE projects ADD COLUMN project_logo_path TEXT;
ALTER TABLE projects ADD COLUMN board_meeting_date DATE;
ALTER TABLE projects ADD COLUMN archivation_status BOOLEAN;
ALTER TABLE projects ADD COLUMN internal_code_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN license_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_hold BOOLEAN;
ALTER TABLE projects ADD COLUMN maintenance_start_date DATE;
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN access_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_ext VARCHAR(10);
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_website_url TEXT;
ALTER TABLE departments ADD COLUMN emergency_exit_route TEXT;
ALTER TABLE departments ADD COLUMN fire_safety_officer_id INTEGER;
ALTER TABLE departments ADD COLUMN equipment_inventory_count INTEGER;
ALTER TABLE departments ADD COLUMN software_license_pool INTEGER;
ALTER TABLE departments ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE departments ADD COLUMN remote_access_vpn_group VARCHAR(50);
ALTER TABLE departments ADD COLUMN physical_access_level INTEGER;
ALTER TABLE departments ADD COLUMN security_clearance_required VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_period_months INTEGER;
ALTER TABLE departments ADD COLUMN training_budget NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN travel_budget NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN events_budget NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN reporting_line_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN department_vision_statement TEXT;
ALTER TABLE departments ADD COLUMN primary_cloud_region VARCHAR(50);
ALTER TABLE departments ADD COLUMN data_storage_tier VARCHAR(20)