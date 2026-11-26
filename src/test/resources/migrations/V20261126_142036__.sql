DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    hours_allocated NUMERIC(5, 2)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A', CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 200000.00, 'Building B', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00, 'active');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 70000.00, 'active');
INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-06-01', '2024-06-01', 1, 101);
INSERT INTO projects VALUES (5002, 'Brand Overhaul', '2023-09-01', '2024-03-01', 2, 102);
INSERT INTO tasks VALUES (9001, 5001, 'Data Backup', 'Perform initial database backup', '2023-07-01 17:00:00', 101);
INSERT INTO tasks VALUES (9002, 5002, 'Logo Design', 'Draft new brand logo', '2023-10-15 17:00:00', 102);
INSERT INTO project_assignments VALUES (1, 5001, 101, 'Lead Developer', 40.00);
INSERT INTO project_assignments VALUES (2, 5002, 102, 'Creative Director', 30.00);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(10);
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN entry_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE tasks ADD COLUMN dependencies INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder VARCHAR(100);
ALTER TABLE tasks ADD COLUMN iteration INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN recurrence VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN passport_info VARCHAR(50);
ALTER TABLE departments ADD COLUMN overhead_rate NUMERIC(5, 4);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN milestone_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE projects ADD COLUMN delivery_mode VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN vacation_days_accrued NUMERIC(4, 1);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN utility_cost NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN sub_contractor_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN environmental_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN marketing_channel VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(4, 2);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN legal_doc_reference VARCHAR(100);
ALTER TABLE tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating_id INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE departments ADD COLUMN internet_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN time_spent_total NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN payroll_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN membership_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN governance_model VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_role_level INTEGER;
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN storage_size_gb INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cross_charge_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN training_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN maintenance_window_start TIMESTAMP;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN climate_control_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE tasks ADD COLUMN root_cause_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_rights_level INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN parking_spaces_count INTEGER;
ALTER TABLE projects ADD COLUMN operational_cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verification_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN vacation_schedule_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_permit_expiry DATE;
ALTER TABLE departments ADD COLUMN maintenance_schedule_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(20);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_assessment_score INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN total_desk_count INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_cost_impact NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN travel_allowance_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN janitorial_service_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_management_methodology VARCHAR(20);
ALTER TABLE tasks ADD COLUMN technical_debt_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN work_from_home_percentage NUMERIC(5, 2)