DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    head_of_dept VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(50),
    years_of_service INTEGER,
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_lead_id INTEGER,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    project_status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    actual_spend NUMERIC(15, 2),
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    assigned_to_emp_id INTEGER,
    task_description TEXT,
    deadline TIMESTAMP,
    is_finished BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    complexity_score INTEGER,
    phase_name VARCHAR(100),
    revision_count INTEGER DEFAULT 0
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN penalty_clause_amount NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE projects ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_auditor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_compliance_status BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_assessment_rating VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN qa_engineer_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN ticket_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN client_approver_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN archiving_status VARCHAR(20);

ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN headquarter_address TEXT;
ALTER TABLE departments ADD COLUMN secondary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_profit_center BOOLEAN;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_accounting_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN disaster_recovery_plan_path VARCHAR(500);

ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(1000);
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(300);