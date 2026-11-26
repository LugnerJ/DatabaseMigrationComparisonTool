DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS report_viewer;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    manager_id INTEGER,
    performance_score INTEGER,
    birth_date DATE,
    address_line1 VARCHAR(200),
    city VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority VARCHAR(20),
    status VARCHAR(20),
    dept_id INTEGER REFERENCES departments(dept_id),
    description TEXT,
    owner_id INTEGER REFERENCES employees(emp_id),
    budget_allocated INTEGER,
    actual_cost INTEGER,
    risk_level VARCHAR(20),
    external_ref_id VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_per_week INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    joining_date DATE,
    leaving_date DATE,
    skill_level VARCHAR(20),
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completed_date DATE,
    priority_level INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_type VARCHAR(50),
    milestone_name VARCHAR(100),
    dependencies TEXT,
    completion_percentage INTEGER,
    last_modified TIMESTAMP
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO service_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO service_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO service_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO service_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO service_admin;

GRANT SELECT ON TABLE departments TO report_viewer;
GRANT SELECT ON TABLE employees TO report_viewer;
GRANT SELECT ON TABLE projects TO report_viewer;
GRANT SELECT ON TABLE project_members TO report_viewer;
GRANT SELECT ON TABLE project_tasks TO report_viewer;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(30);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN version_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN regulatory_compliant BOOLEAN;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack_primary VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack_secondary VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_audit_date DATE;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN team_tags VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN hr_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN access_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN is_shared_service BOOLEAN;
ALTER TABLE departments ADD COLUMN fiscal_year_end VARCHAR(5);
ALTER TABLE project_members ADD COLUMN availability_start_time TIME;
ALTER TABLE project_members ADD COLUMN availability_end_time TIME;
ALTER TABLE project_members ADD COLUMN weekly_report_required BOOLEAN;
ALTER TABLE project_members ADD COLUMN project_clearance_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hardware_provisioned BOOLEAN;
ALTER TABLE project_members ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_card_id VARCHAR(20);
ALTER TABLE project_members ADD COLUMN training_completed BOOLEAN;
ALTER TABLE project_members ADD COLUMN internal_designation VARCHAR(50);
ALTER TABLE project_members ADD COLUMN manager_approval_required BOOLEAN;