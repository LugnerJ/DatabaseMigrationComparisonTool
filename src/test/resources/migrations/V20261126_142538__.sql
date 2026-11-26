DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_log;
DROP TABLE IF EXISTS payroll_history;
DROP TABLE IF EXISTS audit_trail;
DROP TABLE IF EXISTS config_settings;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS read_only_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);
CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_profiles(emp_id),
    priority_level INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_log (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER,
    action_type VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE payroll_history (
    payroll_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    payment_date DATE,
    gross_amount INTEGER,
    tax_deduction INTEGER,
    net_amount INTEGER
);
CREATE TABLE audit_trail (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    record_id INTEGER,
    change_type VARCHAR(20),
    modified_by VARCHAR(50),
    change_time TIMESTAMP
);
CREATE TABLE config_settings (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255),
    is_enabled BOOLEAN
);
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON payroll_history TO hr_admin;
GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employee_profiles TO read_only_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (1, 'Engineering', 'NYC-01', 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (2, 'Marketing', 'SF-02', 250000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (3, 'Sales', 'CHI-03', 150000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (4, 'HR', 'NYC-01', 100000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (5, 'Legal', 'DC-04', 300000.00);
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Active');
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Bob', 'Johnson', 'bob@company.com', 2, '2021-03-22', 82000, 'Active');
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Charlie', 'Davis', 'charlie@company.com', 1, '2019-11-10', 105000, 'Active');
INSERT INTO projects (proj_name, start_date, end_date, manager_id, priority_level, is_active) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 1, TRUE);
INSERT INTO projects (proj_name, start_date, end_date, manager_id, priority_level, is_active) VALUES ('Brand Refresh', '2024-02-01', '2024-06-01', 2, 2, TRUE);
INSERT INTO project_tasks (proj_id, task_description, assigned_to, due_date, estimated_hours, actual_hours) VALUES (1, 'Setup AWS Infrastructure', 1, '2024-03-01', 40, 35);
INSERT INTO project_tasks (proj_id, task_description, assigned_to, due_date, estimated_hours, actual_hours) VALUES (1, 'Data Migration Scripting', 3, '2024-04-01', 80, 75);
INSERT INTO project_tasks (proj_id, task_description, assigned_to, due_date, estimated_hours, actual_hours) VALUES (2, 'Design Logo', 2, '2024-03-15', 20, 18);
INSERT INTO payroll_history (emp_id, payment_date, gross_amount, tax_deduction, net_amount) VALUES (1, '2024-02-28', 8000, 2000, 6000);
INSERT INTO payroll_history (emp_id, payment_date, gross_amount, tax_deduction, net_amount) VALUES (2, '2024-02-28', 7000, 1800, 5200);
INSERT INTO payroll_history (emp_id, payment_date, gross_amount, tax_deduction, net_amount) VALUES (3, '2024-02-28', 9000, 2500, 6500);
INSERT INTO config_settings (config_key, config_value, is_enabled) VALUES ('MAX_LOGIN_ATTEMPTS', '5', TRUE);
INSERT INTO config_settings (config_key, config_value, is_enabled) VALUES ('ENABLE_LOGGING', 'TRUE', TRUE);
INSERT INTO config_settings (config_key, config_value, is_enabled) VALUES ('SESSION_TIMEOUT', '3600', TRUE);
INSERT INTO audit_trail (table_name, record_id, change_type, modified_by, change_time) VALUES ('projects', 1, 'INSERT', 'admin', CURRENT_TIMESTAMP);
INSERT INTO audit_trail (table_name, record_id, change_type, modified_by, change_time) VALUES ('employee_profiles', 1, 'INSERT', 'admin', CURRENT_TIMESTAMP);
ALTER TABLE employee_profiles ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimated INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE payroll_history ADD COLUMN bonus_amount INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN status_update TEXT;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE payroll_history ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE config_settings ADD COLUMN description TEXT;
ALTER TABLE employee_log ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN department_head INTEGER;
ALTER TABLE employee_profiles ADD COLUMN office_building VARCHAR(50);
ALTER TABLE payroll_history ADD COLUMN pay_cycle VARCHAR(20);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE payroll_history ADD COLUMN bank_account_last_four VARCHAR(4);
ALTER TABLE projects ADD COLUMN jira_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE payroll_history ADD COLUMN tax_year INTEGER;
ALTER TABLE config_settings ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE employee_log ADD COLUMN user_agent TEXT;
ALTER TABLE projects ADD COLUMN resource_allocation_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN work_order_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE payroll_history ADD COLUMN payout_method VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_scope VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE payroll_history ADD COLUMN reference_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_score INTEGER;
ALTER TABLE employee_profiles ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN implementation_date DATE;
ALTER TABLE payroll_history ADD COLUMN pay_period_start DATE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN related_jira_ticket VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_visibility VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE payroll_history ADD COLUMN pay_period_end DATE;
ALTER TABLE projects ADD COLUMN project_documentation_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE payroll_history ADD COLUMN deduction_notes TEXT;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN developer_comments TEXT;
ALTER TABLE employee_profiles ADD COLUMN last_promotion_date DATE;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN estimation_methodology VARCHAR(50);
ALTER TABLE payroll_history ADD COLUMN payment_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN unit_test_coverage_pct INTEGER;
ALTER TABLE employee_profiles ADD COLUMN current_project_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_user_id INTEGER;
ALTER TABLE projects ADD COLUMN architecture_diagram_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN code_review_status VARCHAR(20);
ALTER TABLE payroll_history ADD COLUMN bank_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE employee_profiles ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE payroll_history ADD COLUMN payment_method_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blockers_list TEXT;
ALTER TABLE employee_profiles ADD COLUMN bio_text TEXT;
ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN feature_flag_config VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE payroll_history ADD COLUMN employee_bank_account_id INTEGER;
ALTER TABLE projects ADD COLUMN infrastructure_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN office_desk_location VARCHAR(50);
ALTER TABLE departments ADD COLUMN physical_access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN testing_framework VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_variance_pct INTEGER;
ALTER TABLE payroll_history ADD COLUMN ledger_entry_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN language_support_tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN time_spent_summary TEXT;
ALTER TABLE employee_profiles ADD COLUMN social_security_number_masked VARCHAR(20);
ALTER TABLE departments ADD COLUMN access_card_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN data_backup_policy VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_priority_score INTEGER;
ALTER TABLE payroll_history ADD COLUMN transaction_id VARCHAR(100)