DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, UPDATE ON tasks TO staff_user;
GRANT SELECT ON project_assignments TO staff_user;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date) VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', 95000, '2020-01-15');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', 98000, '2019-03-22');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date) VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@corp.com', 82000, '2021-06-10');

INSERT INTO projects (project_id, name, start_date, end_date, status, manager_id) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 101);
INSERT INTO projects (project_id, name, start_date, end_date, status, manager_id) VALUES (502, 'Brand Refresh', '2023-02-01', '2023-08-01', 'Planning', 103);

INSERT INTO tasks (task_id, project_id, title, priority, assigned_to, description) VALUES (1001, 501, 'Setup VPC', 1, 101, 'Configure networking');
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to, description) VALUES (1002, 501, 'Database Migration', 1, 102, 'Migrate existing RDS');
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to, description) VALUES (1003, 502, 'Logo Design', 2, 103, 'Update corporate logo');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated) VALUES (1, 501, 101, 'Lead', 40);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated) VALUES (2, 501, 102, 'Developer', 40);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated) VALUES (3, 502, 103, 'Designer', 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN department_code CHAR(5);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN base_hours INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days INTEGER;
ALTER TABLE employees ADD COLUMN sick_days INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE departments ADD COLUMN office_building_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN parking_spaces_allocated INTEGER;
ALTER TABLE departments ADD COLUMN keycard_access_zone VARCHAR(20);
ALTER TABLE departments ADD COLUMN total_workstations INTEGER;
ALTER TABLE departments ADD COLUMN server_room_access BOOLEAN;
ALTER TABLE departments ADD COLUMN storage_capacity_gb INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule_day VARCHAR(20);
ALTER TABLE departments ADD COLUMN network_subnet_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN print_server_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN supply_vendor_id INTEGER;
ALTER TABLE departments ADD COLUMN asset_tag_prefix VARCHAR(10);
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN audit_result_grade VARCHAR(2);
ALTER TABLE departments ADD COLUMN auditor_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_approval_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_company_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_priority_score INTEGER;
ALTER TABLE projects ADD COLUMN total_budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN actual_expenditure NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE projects ADD COLUMN jira_board_url TEXT;
ALTER TABLE projects ADD COLUMN confluence_page_url TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_meeting_cadence VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN scaling_strategy VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN backup_frequency_hours INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN privacy_policy_version VARCHAR(10);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_path TEXT;
ALTER TABLE projects ADD COLUMN sunset_date DATE;
ALTER TABLE projects ADD COLUMN archive_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN retention_policy_years INTEGER;
ALTER TABLE projects ADD COLUMN key_performance_indicators TEXT;
ALTER TABLE projects ADD COLUMN public_facing_url TEXT;
ALTER TABLE projects ADD COLUMN api_version_main VARCHAR(10);
ALTER TABLE projects ADD COLUMN release_schedule_quarter VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_contractor_count INTEGER;