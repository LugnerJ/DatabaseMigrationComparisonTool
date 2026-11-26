DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_records;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_records;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS report_generator_user;
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE department_records (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES department_records(dept_id),
    salary_amount NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE
);
CREATE TABLE project_records (
    proj_id INTEGER PRIMARY KEY,
    project_title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employee_records(emp_id),
    priority_level INTEGER
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status_code VARCHAR(20)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES project_records(proj_id),
    emp_id INTEGER REFERENCES employee_records(emp_id),
    role_name VARCHAR(100),
    assignment_date DATE
);
GRANT SELECT ON department_records TO data_analyst_user;
GRANT SELECT ON employee_records TO data_analyst_user;
GRANT SELECT ON project_records TO data_analyst_user;
GRANT SELECT ON employee_tasks TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_records TO report_generator_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO report_generator_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO report_generator_user;
INSERT INTO department_records (dept_id, dept_name, location_code, budget_allocation) VALUES (1, 'Engineering', 'US-WEST', 500000.00);
INSERT INTO department_records (dept_id, dept_name, location_code, budget_allocation) VALUES (2, 'Marketing', 'US-EAST', 250000.00);
INSERT INTO department_records (dept_id, dept_name, location_code, budget_allocation) VALUES (3, 'Human Resources', 'EU-WEST', 150000.00);
INSERT INTO employee_records (emp_id, first_name, last_name, email_address, dept_id, salary_amount, hire_date) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000.00, '2020-01-15');
INSERT INTO employee_records (emp_id, first_name, last_name, email_address, dept_id, salary_amount, hire_date) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 88000.00, '2021-03-22');
INSERT INTO employee_records (emp_id, first_name, last_name, email_address, dept_id, salary_amount, hire_date) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 72000.00, '2019-11-05');
INSERT INTO project_records (proj_id, project_title, start_date, lead_emp_id, priority_level) VALUES (5001, 'Cloud Migration', '2023-05-01', 101, 1);
INSERT INTO project_records (proj_id, project_title, start_date, lead_emp_id, priority_level) VALUES (5002, 'Brand Refresh', '2023-06-15', 103, 2);
INSERT INTO employee_tasks (task_id, emp_id, task_description, estimated_hours, status_code) VALUES (9001, 101, 'Refactor Database Layer', 40, 'IN_PROGRESS');
INSERT INTO employee_tasks (task_id, emp_id, task_description, estimated_hours, status_code) VALUES (9002, 102, 'API Documentation', 20, 'PENDING');
INSERT INTO employee_tasks (task_id, emp_id, task_description, estimated_hours, status_code) VALUES (9003, 103, 'Market Analysis Report', 30, 'COMPLETED');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, assignment_date) VALUES (7001, 5001, 101, 'Lead Engineer', '2023-05-01');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, assignment_date) VALUES (7002, 5001, 102, 'Backend Developer', '2023-05-10');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, assignment_date) VALUES (7003, 5002, 103, 'Marketing Coordinator', '2023-06-15');
ALTER TABLE department_records ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_records ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE employee_records ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE department_records ADD COLUMN department_head VARCHAR(100);
ALTER TABLE project_records ADD COLUMN complexity_score INTEGER;
ALTER TABLE employee_tasks ADD COLUMN deadline DATE;
ALTER TABLE employee_records ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN hours_logged NUMERIC(10, 2);
ALTER TABLE department_records ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_records ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_tasks ADD COLUMN category_type VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE department_records ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_records ADD COLUMN owner_team_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_records ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE department_records ADD COLUMN division_name VARCHAR(100);
ALTER TABLE project_records ADD COLUMN access_level INTEGER;
ALTER TABLE employee_tasks ADD COLUMN notes TEXT;
ALTER TABLE employee_records ADD COLUMN termination_date DATE;
ALTER TABLE project_assignments ADD COLUMN verified_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE department_records ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_records ADD COLUMN status_update_date TIMESTAMP;
ALTER TABLE employee_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employee_records ADD COLUMN work_email_alias VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE department_records ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_records ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_records ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE department_records ADD COLUMN annual_goals TEXT;
ALTER TABLE project_records ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employee_records ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_request_id INTEGER;
ALTER TABLE department_records ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE project_records ADD COLUMN milestone_count INTEGER;
ALTER TABLE employee_tasks ADD COLUMN task_type_code VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE department_records ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE project_records ADD COLUMN project_sponsor VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN effort_estimate_days NUMERIC(5, 1);
ALTER TABLE employee_records ADD COLUMN team_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_id INTEGER;
ALTER TABLE department_records ADD COLUMN hr_representative_id INTEGER;
ALTER TABLE project_records ADD COLUMN target_market VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE employee_records ADD COLUMN clearance_expiry_date DATE;
ALTER TABLE project_assignments ADD COLUMN project_phase_id INTEGER;
ALTER TABLE department_records ADD COLUMN last_audit_date DATE;
ALTER TABLE project_records ADD COLUMN platform_tech_stack VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN escalation_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_records ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_request_id INTEGER;
ALTER TABLE department_records ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_records ADD COLUMN dependency_project_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN rework_count INTEGER;
ALTER TABLE employee_records ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN vendor_ref_id VARCHAR(50);
ALTER TABLE department_records ADD COLUMN strategic_priority_id INTEGER;
ALTER TABLE project_records ADD COLUMN legal_hold_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_tasks ADD COLUMN task_phase_id INTEGER;
ALTER TABLE employee_records ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_rate_hourly NUMERIC(10, 2);
ALTER TABLE department_records ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE project_records ADD COLUMN global_impact_score INTEGER;
ALTER TABLE employee_tasks ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN training_status_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_load_id INTEGER;
ALTER TABLE department_records ADD COLUMN is_internal_service BOOLEAN DEFAULT TRUE;
ALTER TABLE project_records ADD COLUMN client_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employee_records ADD COLUMN workspace_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE department_records ADD COLUMN region_id INTEGER;
ALTER TABLE project_records ADD COLUMN budget_overrun_pct NUMERIC(5, 2);
ALTER TABLE employee_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE employee_records ADD COLUMN tax_status_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN work_order_number VARCHAR(50);
ALTER TABLE department_records ADD COLUMN parent_org_id INTEGER;
ALTER TABLE project_records ADD COLUMN sustainability_index NUMERIC(4, 2);
ALTER TABLE employee_tasks ADD COLUMN next_review_date DATE;
ALTER TABLE employee_records ADD COLUMN contract_type_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;
ALTER TABLE department_records ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_records ADD COLUMN data_classification_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN blocker_details TEXT;
ALTER TABLE employee_records ADD COLUMN user_group_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_entry_required BOOLEAN DEFAULT TRUE;
ALTER TABLE department_records ADD COLUMN geo_cluster_id INTEGER;
ALTER TABLE project_records ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE employee_tasks ADD COLUMN feedback_id INTEGER;
ALTER TABLE employee_records ADD COLUMN onboarding_completed_date DATE;
ALTER TABLE project_assignments ADD COLUMN contract_ref_id VARCHAR(50);
ALTER TABLE department_records ADD COLUMN audit_score INTEGER;
ALTER TABLE project_records ADD COLUMN project_type_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN automated_test_run_id INTEGER;
ALTER TABLE employee_records ADD COLUMN clearance_level_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_group_id INTEGER