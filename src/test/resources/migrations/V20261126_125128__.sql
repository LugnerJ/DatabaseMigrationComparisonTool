DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_locations;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS audit_trails;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE company_locations (
    location_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    region VARCHAR(100),
    established_date DATE
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location_id INTEGER REFERENCES company_locations(location_id),
    manager_name VARCHAR(255)
);
CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_name VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description VARCHAR(255)
);
CREATE TABLE company_assets (
    asset_id INTEGER PRIMARY KEY,
    asset_name VARCHAR(255),
    purchase_cost NUMERIC(12, 2),
    assigned_to_emp_id INTEGER REFERENCES employee_details(emp_id)
);
CREATE TABLE inventory_logs (
    log_id INTEGER PRIMARY KEY,
    asset_id INTEGER REFERENCES company_assets(asset_id),
    event_type VARCHAR(100),
    timestamp TIMESTAMP
);
CREATE TABLE audit_trails (
    audit_id INTEGER PRIMARY KEY,
    table_name VARCHAR(100),
    action_performed VARCHAR(100),
    performed_by VARCHAR(100),
    execution_time TIMESTAMP
);
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON company_locations, departments, employee_details, projects, project_milestones, project_tasks, project_assignments, company_assets, inventory_logs, audit_trails TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_assignments, inventory_logs, audit_trails TO dev_user;
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN email_address VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN office_building_floor INTEGER;
ALTER TABLE projects ADD COLUMN client_reference_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(150);
ALTER TABLE projects ADD COLUMN secondary_lead_emp_id INTEGER;
ALTER TABLE company_locations ADD COLUMN latitude NUMERIC(10, 7);
ALTER TABLE company_locations ADD COLUMN longitude NUMERIC(10, 7);
ALTER TABLE company_locations ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE company_locations ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE departments ADD COLUMN is_support_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE company_assets ADD COLUMN maintenance_interval_days INTEGER;
ALTER TABLE company_assets ADD COLUMN last_serviced_date DATE;
ALTER TABLE company_assets ADD COLUMN manufacturer VARCHAR(255);
ALTER TABLE company_assets ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE company_assets ADD COLUMN insurance_provider VARCHAR(255);
ALTER TABLE inventory_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE inventory_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE inventory_logs ADD COLUMN system_module VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN transaction_id BIGINT;
ALTER TABLE audit_trails ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN previous_value TEXT;
ALTER TABLE audit_trails ADD COLUMN new_value TEXT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN assigned_to_emp_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_milestones ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN approval_manager_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN category_type VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN external_link_ref VARCHAR(500);