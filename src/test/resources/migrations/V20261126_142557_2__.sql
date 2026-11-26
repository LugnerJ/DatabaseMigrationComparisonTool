DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE,
    head_count INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary NUMERIC(15, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1,
    estimated_hours NUMERIC(5, 1)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;
GRANT SELECT ON task_comments TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');

INSERT INTO employees (first_name, last_name, email, department_id, salary) 
VALUES ('John', 'Doe', 'john.doe@example.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, 72000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) 
VALUES ('Alice', 'Brown', 'alice.brown@example.com', 3, 95000.00);

INSERT INTO projects (title, budget, status) VALUES ('Database Migration', 50000.00, 'IN_PROGRESS');
INSERT INTO projects (title, budget, status) VALUES ('Cloud Integration', 120000.00, 'PLANNED');
INSERT INTO projects (title, budget, status) VALUES ('Website Redesign', 30000.00, 'COMPLETED');

INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) 
VALUES (1, 'Schema Design', 1, 20.5);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) 
VALUES (1, 'Data Import', 1, 15.0);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) 
VALUES (2, 'API Setup', 1, 40.0);

INSERT INTO task_comments (task_id, comment_text, author_id) 
VALUES (1, 'Initial phase completed.', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) 
VALUES (2, 'Waiting for clean data.', 1);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(50);
ALTER TABLE employees ADD COLUMN position_title VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE task_comments ADD COLUMN severity VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(255);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE task_comments ADD COLUMN action_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN bug_id_reference VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN system_log_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN sector_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN cost_code_prefix VARCHAR(10);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN developer_comments TEXT;
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN is_active_dept BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_assessment_date DATE;
ALTER TABLE departments ADD COLUMN access_control_group VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications_list TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_multiplier NUMERIC(3, 2) DEFAULT 1.0;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE departments ADD COLUMN work_shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fiscal_quarter_start VARCHAR(10);
ALTER TABLE employees ADD COLUMN pension_fund_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_cost_center VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN hr_representative_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN estimated_roi NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN department_website VARCHAR(500);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN storage_location_id INTEGER;
ALTER TABLE departments ADD COLUMN storage_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_contractor_ref VARCHAR(100);
ALTER TABLE departments ADD COLUMN maintenance_schedule_id INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE employees ADD COLUMN work_from_home_allowance NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN quality_assurance_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN building_access_level INTEGER;
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
ALTER TABLE departments ADD COLUMN team_capacity_units VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_grade_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN last_status_update TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_audit_frequency VARCHAR(50);
ALTER TABLE employees ADD COLUMN library_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_type_category VARCHAR(50);
ALTER TABLE departments ADD COLUMN payroll_cycle_day INTEGER;
ALTER TABLE employees ADD COLUMN workspace_location_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE departments ADD COLUMN project_portfolio_id INTEGER;
ALTER TABLE employees ADD COLUMN corporate_credit_card_limit NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN market_segment_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN meeting_room_limit INTEGER;
ALTER TABLE employees ADD COLUMN time_zone_offset_utc VARCHAR(10);
ALTER TABLE projects ADD COLUMN data_privacy_compliant BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE employees ADD COLUMN mentorship_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN launch_phase_flag VARCHAR(20);
ALTER TABLE departments ADD COLUMN reporting_line_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_review_cycle_months INTEGER;
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_ready BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_furniture_inventory_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN annual_leave_days_total INTEGER;
ALTER TABLE projects ADD COLUMN legacy_system_migration_id VARCHAR(50)