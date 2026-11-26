DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    region VARCHAR(50),
    headcount INTEGER DEFAULT 0
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(100),
    city VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    budget_allocated NUMERIC(15, 2),
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    priority INTEGER DEFAULT 1,
    tags TEXT[],
    notes TEXT,
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_in_project VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_per_week INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT manager_role TO app_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, NULL, 'Core tech group', TRUE, 'North', 50);
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 200000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, NULL, 'Revenue generation', TRUE, 'South', 30);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000.00, 'Software Engineer', '555-0101', '123 Main St', 'New York', '10001', 'USA', 'active');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 2, '2019-05-20', 75000.00, 'Sales Manager', '555-0102', '456 Oak Ave', 'Chicago', '60601', 'USA', 'active');
INSERT INTO projects VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'in-progress', 100000.00, 101, 1, 1, ARRAY['cloud', 'migration'], 'Phase 1 development', CURRENT_TIMESTAMP);
INSERT INTO project_members VALUES (1, 1001, 101, 'Lead', '2023-01-01', 40);
INSERT INTO project_tasks VALUES (5001, 1001, 'Design Architecture', 'Drafting the new system design', 101, '2023-03-01', FALSE, 40, 0, 5);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN participation_rate NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_members ADD COLUMN manager_approval BOOLEAN;
ALTER TABLE departments ADD COLUMN overhead_rate NUMERIC(4, 2);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN active_fiscal_year INTEGER;
ALTER TABLE employees ADD COLUMN tax_id_masked VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN creation_source VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automated_task BOOLEAN;
ALTER TABLE departments ADD COLUMN utility_cost_estimate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN work_from_home BOOLEAN;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN batch_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN resolution_time_hours INTEGER;
ALTER TABLE departments ADD COLUMN safety_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE departments ADD COLUMN janitorial_provider VARCHAR(50);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN board_member_assigned BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN template_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sub_task_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN climate_control_mode VARCHAR(20);
ALTER TABLE employees ADD COLUMN primary_skill_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE departments ADD COLUMN renovation_date DATE;
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE projects ADD COLUMN audit_compliance_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN log_entry_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN occupancy_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN retirement_eligibility_date DATE;
ALTER TABLE projects ADD COLUMN strategic_importance_index INTEGER;
ALTER TABLE project_tasks ADD COLUMN execution_environment VARCHAR(20);
ALTER TABLE departments ADD COLUMN waste_management_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN disciplinary_record_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN data_retention_policy_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN parallel_execution_id VARCHAR(20)