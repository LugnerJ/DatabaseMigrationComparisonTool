DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    assigned_dept_id INTEGER,
    budget_limit DECIMAL(15, 2),
    documentation_url VARCHAR(500),
    is_confidential BOOLEAN DEFAULT FALSE,
    milestone_count INTEGER DEFAULT 0
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary DECIMAL(15, 2),
    role_title VARCHAR(100),
    years_of_experience INTEGER,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    emergency_contact VARCHAR(100)
);

CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_worked DECIMAL(5, 2),
    task_description TEXT,
    log_date DATE,
    is_billable BOOLEAN DEFAULT TRUE,
    approved_by VARCHAR(100),
    submission_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    error_flag BOOLEAN DEFAULT FALSE,
    severity_level INTEGER DEFAULT 1
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_in_project VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    expected_completion_date DATE,
    allocation_percentage DECIMAL(5, 2),
    is_primary_lead BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON work_logs TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT, INSERT ON work_logs TO staff_member;
GRANT SELECT ON project_assignments TO staff_member;

INSERT INTO departments (dept_id, name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, office_location, budget_allocation) VALUES (2, 'HR', 'Building B', 100000.00);

INSERT INTO projects (project_id, project_name, status, priority_level, assigned_dept_id) VALUES (101, 'Migration Alpha', 'Active', 1, 1);
INSERT INTO projects (project_id, project_name, status, priority_level, assigned_dept_id) VALUES (102, 'Beta Refactoring', 'Planning', 2, 1);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2023-01-15', 1, 75000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@company.com', '2023-02-20', 1, 82000.00);

INSERT INTO work_logs (emp_id, project_id, hours_worked, task_description, log_date) VALUES (1, 101, 8.0, 'Database Schema Setup', '2023-10-01');
INSERT INTO work_logs (emp_id, project_id, hours_worked, task_description, log_date) VALUES (2, 101, 7.5, 'API Implementation', '2023-10-01');

INSERT INTO project_assignments (emp_id, project_id, role_in_project, allocation_percentage) VALUES (1, 101, 'Backend Developer', 100.00);
INSERT INTO project_assignments (emp_id, project_id, role_in_project, allocation_percentage) VALUES (2, 101, 'Lead Architect', 50.00);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER DEFAULT 20;
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_hours_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN company_car_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(100);
ALTER TABLE employees ADD COLUMN professional_certification_list TEXT;
ALTER TABLE employees ADD COLUMN hardware_id_assigned VARCHAR(100);
ALTER TABLE employees ADD COLUMN software_license_keys TEXT;
ALTER TABLE employees ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN entry_badge_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN network_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN canteen_allowance DECIMAL(10, 2);
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN dental_plan_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN eye_care_plan_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_scope_description TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_requirement_flags TEXT;
ALTER TABLE projects ADD COLUMN maintenance_window_days INTEGER;
ALTER TABLE projects ADD COLUMN external_contractor_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN total_budget_spent DECIMAL(15, 2);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN hardware_requirements TEXT;
ALTER TABLE projects ADD COLUMN infrastructure_dependency_list TEXT;
ALTER TABLE projects ADD COLUMN security_audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN release_version VARCHAR(20);
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN slack_channel_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN dashboard_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_owner_email VARCHAR(255)