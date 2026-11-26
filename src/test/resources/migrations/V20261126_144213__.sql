DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_branches;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE company_branches (
    branch_id SERIAL PRIMARY KEY,
    branch_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    region_code VARCHAR(10),
    establishment_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    office_capacity INTEGER,
    floor_count INTEGER,
    has_parking BOOLEAN,
    security_level INTEGER,
    last_audit_date TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    branch_id INTEGER REFERENCES company_branches(branch_id),
    dept_name VARCHAR(100) NOT NULL,
    budget_allocation NUMERIC(15, 2),
    head_of_dept VARCHAR(255),
    cost_center_code VARCHAR(20),
    office_room_number VARCHAR(10),
    extension_number VARCHAR(10),
    is_remote_friendly BOOLEAN,
    target_kpi_score INTEGER,
    annual_growth_rate NUMERIC(5, 2)
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255) UNIQUE,
    hire_date DATE,
    job_title VARCHAR(100),
    salary_grade INTEGER,
    is_contractor BOOLEAN,
    emergency_contact_name VARCHAR(255),
    emergency_phone VARCHAR(20),
    years_experience INTEGER,
    certifications TEXT,
    primary_language VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    expected_end_date DATE,
    priority_level INTEGER,
    is_confidential BOOLEAN,
    client_name VARCHAR(255),
    project_manager_id INTEGER REFERENCES employee_details(emp_id),
    budget_limit NUMERIC(18, 2),
    current_status VARCHAR(50),
    technical_stack TEXT,
    documentation_url VARCHAR(500)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to_emp_id INTEGER REFERENCES employee_details(emp_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_complexity INTEGER,
    is_completed BOOLEAN,
    dependency_task_id INTEGER,
    phase_name VARCHAR(50),
    priority_value INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description VARCHAR(255),
    hourly_rate NUMERIC(10, 2),
    is_billable BOOLEAN,
    allocation_percentage INTEGER,
    assignment_start_date DATE,
    assignment_end_date DATE,
    approver_name VARCHAR(255),
    notes TEXT,
    security_clearance_id INTEGER
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

ALTER TABLE company_branches ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN middle_initial CHAR(1);
ALTER TABLE projects ADD COLUMN region_office_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE company_branches ADD COLUMN fiber_optic_available BOOLEAN;
ALTER TABLE departments ADD COLUMN is_flagged_for_review BOOLEAN;
ALTER TABLE employee_details ADD COLUMN primary_system_account VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_sponsor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_externally_auditable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN billing_cycle_days INTEGER;

INSERT INTO company_branches (branch_name, location_city, region_code) VALUES ('HQ', 'New York', 'US-EAST');
INSERT INTO departments (branch_id, dept_name, budget_allocation) VALUES (1, 'Engineering', 500000.00);
INSERT INTO employee_details (dept_id, first_name, last_name, email_address) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO projects (project_name, current_status) VALUES ('Alpha Migration', 'IN-PROGRESS');
INSERT INTO project_tasks (project_id, task_description, is_completed) VALUES (1, 'Database Schema Setup', FALSE);
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');