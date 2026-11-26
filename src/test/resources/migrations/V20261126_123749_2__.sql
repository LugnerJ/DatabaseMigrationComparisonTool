DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    location_city VARCHAR(50),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    internal_notes TEXT
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    ssn_last_four VARCHAR(4),
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE project_details (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_dept_id INTEGER REFERENCES departments(dept_id),
    project_status VARCHAR(20),
    budget_allocation INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    phase_description TEXT
);
CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_type VARCHAR(50),
    quantity INTEGER,
    purchase_date DATE,
    last_maintenance DATE,
    is_serviceable BOOLEAN
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    due_date TIMESTAMP,
    completion_status VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(10)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    assignment_date DATE,
    hours_allocated INTEGER,
    is_primary BOOLEAN
);
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT ON departments TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_details TO project_lead;
GRANT SELECT, INSERT ON project_assignments TO project_lead;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN yearly_bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN regional_hq_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN compliance_officer_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE project_details ADD COLUMN client_name VARCHAR(150);
ALTER TABLE project_details ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_details ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_details ADD COLUMN milestones_count INTEGER;
ALTER TABLE project_details ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_details ADD COLUMN external_reference_number VARCHAR(100);
ALTER TABLE project_details ADD COLUMN project_lead_id INTEGER;
ALTER TABLE department_resources ADD COLUMN depreciation_rate NUMERIC(5, 2);
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN warranty_expiry DATE;
ALTER TABLE employee_tasks ADD COLUMN approval_required BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN approver_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN category_code VARCHAR(10);
ALTER TABLE employee_tasks ADD COLUMN internal_reference_id VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN is_recurrent BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN skill_set_required VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN performance_review_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN is_fully_committed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN override_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_token VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN status_history TEXT;
ALTER TABLE project_assignments ADD COLUMN validation_date DATE;
ALTER TABLE project_assignments ADD COLUMN supervisor_comment TEXT;
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE project_assignments ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN security_group_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_folder_path TEXT;
ALTER TABLE project_assignments ADD COLUMN sync_status VARCHAR(20)