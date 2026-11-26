DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    department_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER,
    office_location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority_level INTEGER,
    owner_id INTEGER,
    metadata_info TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    access_level VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(250),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON company_departments TO project_manager;

GRANT SELECT ON projects TO team_lead;
GRANT SELECT, INSERT ON project_tasks TO team_lead;

INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@company.com', 82000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (3, 'Bob', 'Johnson', 'bob.johnson@company.com', 65000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (4, 'Alice', 'Williams', 'alice.w@company.com', 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (5, 'Charlie', 'Brown', 'charlie.b@company.com', 55000.00);

INSERT INTO company_departments (dept_name, manager_id, office_location, budget_limit) VALUES ('Engineering', 2, 'Building A', 500000.00);
INSERT INTO company_departments (dept_name, manager_id, office_location, budget_limit) VALUES ('Marketing', 1, 'Building B', 250000.00);

INSERT INTO projects (project_name, start_date, end_date, budget_allocated, status, priority_level, owner_id) VALUES ('Alpha Upgrade', '2023-01-01', '2023-12-31', 100000.00, 'In Progress', 1, 2);
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, status, priority_level, owner_id) VALUES ('Beta Launch', '2023-06-01', '2024-06-01', 150000.00, 'Planning', 2, 4);

INSERT INTO project_members (project_id, employee_id, role_description, access_level) VALUES (1, 1, 'Coordinator', 'Write');
INSERT INTO project_members (project_id, employee_id, role_description, access_level) VALUES (1, 3, 'Developer', 'Read');
INSERT INTO project_members (project_id, employee_id, role_description, access_level) VALUES (2, 5, 'Analyst', 'Read');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Database Schema Design', 3, '2023-03-01 17:00:00', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'API Integration', 1, '2023-04-15 17:00:00', 80);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Market Research', 5, '2023-08-01 17:00:00', 120);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_external BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_logged NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE project_members ADD COLUMN vacation_days_used INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE project_members ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN bug_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN refactored_code BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN auto_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE company_departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN overhead_rate NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN certification_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_worker BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE project_tasks ADD COLUMN client_approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN security_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(18, 2);
ALTER TABLE projects ADD COLUMN renewal_date DATE;
ALTER TABLE projects ADD COLUMN penalty_clause_active BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_cycle_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN feature_flag_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN rollback_plan_exists BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE employees ADD COLUMN employee_status_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN total_service_years INTEGER;
ALTER TABLE employees ADD COLUMN retirement_eligibility_date DATE;
ALTER TABLE company_departments ADD COLUMN profit_center_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN unit_head_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN project_assignment_pct NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN bonus_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN mentorship_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN meeting_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN kanban_column_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN wiki_page_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE projects ADD COLUMN impact_area VARCHAR(100);
ALTER TABLE projects ADD COLUMN governance_model VARCHAR(50);
ALTER TABLE projects ADD COLUMN sunset_date DATE;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN access_badge_number VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN fiscal_year_end_month INTEGER;
ALTER TABLE company_departments ADD COLUMN primary_product_line VARCHAR(100);
ALTER TABLE project_members ADD COLUMN skill_set_id INTEGER;
ALTER TABLE project_members ADD COLUMN hourly_bill_rate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_budget_impact NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN actual_budget_impact NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN quality_audit_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tech_debt_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN regression_suite_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN deployment_priority VARCHAR(20);
ALTER TABLE projects ADD COLUMN legal_clearance_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN copyright_holder VARCHAR(255);
ALTER TABLE projects ADD COLUMN rfp_reference_number VARCHAR(50);
ALTER TABLE project_members ADD COLUMN training_status_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN clearance_expiry_date DATE;
ALTER TABLE project_tasks ADD COLUMN code_review_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN release_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN architecture_board_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN data_privacy_review_date DATE;