DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER,
    salary NUMERIC(12, 2),
    status VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    department_id INTEGER,
    description TEXT
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER,
    deadline DATE,
    status VARCHAR(50),
    estimated_hours INTEGER,
    completed_hours INTEGER,
    complexity_level INTEGER
);
INSERT INTO departments (department_id, department_name, budget, location) VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments (department_id, department_name, budget, location) VALUES (2, 'Marketing', 250000.00, 'San Francisco');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2022-01-15', 1, 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 1, 88000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, budget_allocated, department_id) VALUES (501, 'Cloud Migration', '2023-06-01', '2023-12-31', 1, 150000.00, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, status, estimated_hours) VALUES (1001, 501, 'Infrastructure Setup', 101, '2023-07-01', 'Completed', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, status, estimated_hours) VALUES (1002, 501, 'Database Tuning', 102, '2023-08-15', 'InProgress', 80);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN kpi_goal TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN review_date DATE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee VARCHAR(255);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_fragment VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE projects ADD COLUMN legacy_system_ref VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_proficiencies TEXT;
ALTER TABLE project_tasks ADD COLUMN auto_escalation BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_department VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE departments ADD COLUMN corporate_entity VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_shared_service BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN audit_log_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN external_partner_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN dietary_preferences TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_jurisdiction VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_maturity_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE departments ADD COLUMN administrative_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN clearance_expiration DATE;
ALTER TABLE project_tasks ADD COLUMN impact_summary TEXT;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN work_order_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_website_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE employees ADD COLUMN home_country VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN error_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN peak_season_months VARCHAR(50);
ALTER TABLE projects ADD COLUMN contingency_fund NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN employee_grade VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN owner_group VARCHAR(50);
ALTER TABLE departments ADD COLUMN compliance_officer VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_scope_doc_ref VARCHAR(255);
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN post_mortem_report_ref VARCHAR(255);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN environment_type VARCHAR(20)