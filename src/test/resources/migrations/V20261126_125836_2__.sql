DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    rank_level INTEGER,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_date DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON project_members TO developer_user;

INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'HR', 100000.00, 'Building B');
INSERT INTO departments (department_id, name, budget, location) VALUES (3, 'Marketing', 200000.00, 'Building C');
INSERT INTO departments (department_id, name, budget, location) VALUES (4, 'Finance', 300000.00, 'Building D');
INSERT INTO departments (department_id, name, budget, location) VALUES (5, 'Sales', 250000.00, 'Building E');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, rank_level) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00, 1, 5);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, rank_level) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000.00, 1, 4);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, rank_level) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 75000.00, 2, 3);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, rank_level) VALUES (104, 'David', 'Davis', 'david@company.com', '2022-07-19', 80000.00, 3, 4);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, rank_level) VALUES (105, 'Eve', 'Evans', 'eve@company.com', '2023-01-10', 90000.00, 1, 5);

INSERT INTO projects (project_id, project_name, start_date, deadline, manager_id, status, priority) VALUES (1001, 'Cloud Migration', '2024-01-01', '2024-12-31', 101, 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, deadline, manager_id, status, priority) VALUES (1002, 'HR Portal Update', '2024-02-01', '2024-06-30', 103, 'Planned', 2);
INSERT INTO projects (project_id, project_name, start_date, deadline, manager_id, status, priority) VALUES (1003, 'Market Research', '2024-03-01', '2024-09-30', 104, 'Active', 3);

INSERT INTO project_tasks (task_id, project_id, title, estimated_hours, actual_hours, completed, assigned_to) VALUES (5001, 1001, 'Setup AWS environment', 40, 35, TRUE, 102);
INSERT INTO project_tasks (task_id, project_id, title, estimated_hours, actual_hours, completed, assigned_to) VALUES (5002, 1001, 'Database Migration', 80, 0, FALSE, 102);
INSERT INTO project_tasks (task_id, project_id, title, estimated_hours, actual_hours, completed, assigned_to) VALUES (5003, 1002, 'Design UX', 20, 0, FALSE, 105);

INSERT INTO project_members (project_id, employee_id, role, joined_date) VALUES (1001, 101, 'Manager', '2024-01-01');
INSERT INTO project_members (project_id, employee_id, role, joined_date) VALUES (1001, 102, 'Lead Developer', '2024-01-01');
INSERT INTO project_members (project_id, employee_id, role, joined_date) VALUES (1002, 103, 'Coordinator', '2024-02-01');
INSERT INTO project_members (project_id, employee_id, role, joined_date) VALUES (1003, 104, 'Analyst', '2024-03-01');
INSERT INTO project_members (project_id, employee_id, role, joined_date) VALUES (1001, 105, 'Developer', '2024-01-10');

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN start_date DATE;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_members ADD COLUMN access_rights VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline_reminder_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN assigned_department INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE project_members ADD COLUMN project_role_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN office_id INTEGER;
ALTER TABLE employees ADD COLUMN travel_preference VARCHAR(20);
ALTER TABLE project_members ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN task_notes TEXT;
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_arrangement VARCHAR(20);
ALTER TABLE project_members ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours TEXT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN is_active_member BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN phase_start_date DATE;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN project_contribution_score INTEGER;
ALTER TABLE projects ADD COLUMN closing_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN last_comment_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE employees ADD COLUMN career_path_goal TEXT;
ALTER TABLE project_members ADD COLUMN role_description TEXT;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN sustainability_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_training_date DATE;
ALTER TABLE project_members ADD COLUMN engagement_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN objective_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE departments ADD COLUMN fleet_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN bonus_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN total_earned_credits INTEGER;
ALTER TABLE projects ADD COLUMN reporting_frequency VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN expected_quality_standard VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_approval_level INTEGER;
ALTER TABLE employees ADD COLUMN leave_balance INTEGER;
ALTER TABLE project_members ADD COLUMN project_impact_score INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN issue_reference_id INTEGER;
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN daily_attendance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_contact_info TEXT;
ALTER TABLE project_tasks ADD COLUMN bug_severity VARCHAR(20);
ALTER TABLE departments ADD COLUMN vendor_contact_id INTEGER;
ALTER TABLE employees ADD COLUMN pension_fund_number VARCHAR(50);
ALTER TABLE project_members ADD COLUMN time_off_taken_hours INTEGER;
ALTER TABLE projects ADD COLUMN vendor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN access_zone_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE project_members ADD COLUMN performance_review_date DATE;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(50);
ALTER TABLE project_members ADD COLUMN project_authorization_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN steering_committee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN approval_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_audit_reference VARCHAR(50);
ALTER TABLE employees ADD COLUMN disciplinary_record_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN project_charter_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN workflow_id INTEGER;
ALTER TABLE departments ADD COLUMN department_website_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN retirement_date DATE;
ALTER TABLE project_members ADD COLUMN project_specialization_tags TEXT;
ALTER TABLE projects ADD COLUMN project_summary_text TEXT;
ALTER TABLE project_tasks ADD COLUMN status_update_frequency_days INTEGER