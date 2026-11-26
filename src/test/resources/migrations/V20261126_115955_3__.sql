DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS readonly_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary DECIMAL(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget DECIMAL(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO application_user;

GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON project_members TO readonly_user;
GRANT SELECT ON project_tasks TO readonly_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN budget_limit DECIMAL(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(5, 2);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE audit_logs ADD COLUMN changed_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(5, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN gender CHAR(1);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN extension_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN status VARCHAR(50);
ALTER TABLE departments ADD COLUMN secret_key VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(id);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_cost DECIMAL(15, 2);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE employees ADD COLUMN work_hours_per_week INTEGER;
ALTER TABLE departments ADD COLUMN mailing_list VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN tax_registration_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE projects ADD COLUMN quarterly_review_date DATE;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN source_branch VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN artifact_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(50);
ALTER TABLE employees ADD COLUMN retirement_date DATE;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN execution_order INTEGER;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN git_commit_hash VARCHAR(40);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN annual_review_month VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN feedback_score DECIMAL(3, 2);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE departments ADD COLUMN primary_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE employees ADD COLUMN security_pin VARCHAR(10);
ALTER TABLE departments ADD COLUMN archive_date DATE;
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE departments ADD COLUMN contact_person_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN impact_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN access_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN employment_agreement_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN reporting_structure_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_owner_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_question_answer VARCHAR(255);
ALTER TABLE departments ADD COLUMN access_group_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN expected_outcome TEXT;
ALTER TABLE projects ADD COLUMN release_version VARCHAR(20);