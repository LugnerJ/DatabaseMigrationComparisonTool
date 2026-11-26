DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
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
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    status VARCHAR(20) DEFAULT 'pending'
);

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00, 1, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 75000.00, 2, 'Marketing Lead');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (500, 'Cloud Migration', '2023-06-01', '2023-12-31', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date) VALUES (1000, 500, 'Design Architecture', 101, '2023-07-01');

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN scope_statement TEXT;
ALTER TABLE project_tasks ADD COLUMN stakeholder_id INTEGER;
ALTER TABLE departments ADD COLUMN compliance_level VARCHAR(10);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_balance INTEGER;
ALTER TABLE projects ADD COLUMN governance_model VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_factor INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(50);
ALTER TABLE projects ADD COLUMN delivery_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(50);
ALTER TABLE projects ADD COLUMN resource_plan VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE departments ADD COLUMN access_level INTEGER;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN communication_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN impact_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN profit_center_id INTEGER;
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN automated_task_id INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN environment_scope VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3,1);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE employees ADD COLUMN mentor_emp_id INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN log_retention_days INTEGER;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurring_pattern VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN hardware_requirements TEXT;
ALTER TABLE departments ADD COLUMN connectivity_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN training_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE departments ADD COLUMN emergency_contact_ext VARCHAR(10);
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN software_stack VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN error_handling_protocol TEXT;
ALTER TABLE departments ADD COLUMN furniture_inventory_id INTEGER;
ALTER TABLE employees ADD COLUMN payroll_bank_account VARCHAR(30);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN contingency_plan TEXT;
ALTER TABLE departments ADD COLUMN local_tax_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN uptime_sla_percentage NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN signage_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN escalation_contact_id INTEGER