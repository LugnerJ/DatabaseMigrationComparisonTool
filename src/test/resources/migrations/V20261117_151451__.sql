DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE system_configurations (
    config_id INTEGER PRIMARY KEY,
    key_name VARCHAR(255) NOT NULL,
    key_value VARCHAR(255) NOT NULL,
    is_active BOOLEAN NOT NULL,
    created_at TIMESTAMP NOT NULL,
    updated_at TIMESTAMP NOT NULL,
    description TEXT,
    version_number INTEGER,
    env_type VARCHAR(50),
    created_by VARCHAR(100)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    event_time TIMESTAMP,
    actor_name VARCHAR(100),
    affected_table VARCHAR(100),
    query_text TEXT,
    severity_level INTEGER,
    is_success BOOLEAN,
    client_ip VARCHAR(45),
    error_message TEXT
);
CREATE TABLE department_budgets (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(150),
    annual_budget NUMERIC(15, 2),
    currency_code VARCHAR(3),
    fiscal_year INTEGER,
    region_code VARCHAR(10),
    manager_name VARCHAR(150),
    approval_status VARCHAR(50),
    last_review_date DATE,
    notes TEXT
);
CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255),
    hire_date DATE,
    department_id INTEGER,
    job_title VARCHAR(150),
    salary_basis NUMERIC(15, 2),
    is_full_time BOOLEAN,
    contract_end_date DATE
);
CREATE TABLE employee_performance (
    perf_id INTEGER PRIMARY KEY,
    emp_id INTEGER,
    review_period_start DATE,
    review_period_end DATE,
    rating_score INTEGER,
    reviewer_comments TEXT,
    goal_met_percentage NUMERIC(5, 2),
    bonus_eligible BOOLEAN,
    next_review_due DATE,
    department_id INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    emp_id INTEGER,
    assigned_date DATE,
    estimated_completion DATE,
    hours_allocated INTEGER,
    priority_level VARCHAR(20),
    project_status VARCHAR(50),
    project_lead VARCHAR(150),
    is_billable BOOLEAN
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO system_configurations (config_id, key_name, key_value, is_active, created_at, updated_at) VALUES (1, 'max_connections', '100', true, '2023-01-01 00:00:00', '2023-01-01 00:00:00');
INSERT INTO system_configurations (config_id, key_name, key_value, is_active, created_at, updated_at) VALUES (2, 'min_password_length', '12', true, '2023-01-01 00:00:00', '2023-01-01 00:00:00');
INSERT INTO department_budgets (dept_id, dept_name, annual_budget, currency_code, fiscal_year, region_code) VALUES (10, 'Engineering', 5000000.00, 'USD', 2024, 'US-EAST');
INSERT INTO department_budgets (dept_id, dept_name, annual_budget, currency_code, fiscal_year, region_code) VALUES (20, 'Marketing', 2500000.00, 'USD', 2024, 'US-WEST');
INSERT INTO department_budgets (dept_id, dept_name, annual_budget, currency_code, fiscal_year, region_code) VALUES (30, 'Sales', 3200000.00, 'USD', 2024, 'EU-NORTH');
INSERT INTO department_budgets (dept_id, dept_name, annual_budget, currency_code, fiscal_year, region_code) VALUES (40, 'Human Resources', 800000.00, 'USD', 2024, 'US-CENTRAL');
INSERT INTO department_budgets (dept_id, dept_name, annual_budget, currency_code, fiscal_year, region_code) VALUES (50, 'Finance', 1500000.00, 'USD', 2024, 'US-EAST');
INSERT INTO employee_records (emp_id, first_name, last_name, email_address, hire_date, department_id, job_title) VALUES (101, 'John', 'Doe', 'john.doe@company.com', '2020-05-15', 10, 'Senior Developer');
INSERT INTO employee_records (emp_id, first_name, last_name, email_address, hire_date, department_id, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', '2019-03-22', 20, 'Marketing Manager');
INSERT INTO employee_records (emp_id, first_name, last_name, email_address, hire_date, department_id, job_title) VALUES (103, 'Alice', 'Johnson', 'alice.j@company.com', '2021-11-01', 30, 'Sales Rep');
INSERT INTO employee_records (emp_id, first_name, last_name, email_address, hire_date, department_id, job_title) VALUES (104, 'Bob', 'Brown', 'bob.b@company.com', '2018-07-19', 10, 'DevOps Engineer');
INSERT INTO employee_records (emp_id, first_name, last_name, email_address, hire_date, department_id, job_title) VALUES (105, 'Charlie', 'Davis', 'charlie.d@company.com', '2022-02-10', 40, 'HR Specialist');
INSERT INTO employee_performance (perf_id, emp_id, review_period_start, review_period_end, rating_score, goal_met_percentage) VALUES (1, 101, '2023-01-01', '2023-12-31', 5, 98.50);
INSERT INTO employee_performance (perf_id, emp_id, review_period_start, review_period_end, rating_score, goal_met_percentage) VALUES (2, 102, '2023-01-01', '2023-12-31', 4, 92.00);
INSERT INTO employee_performance (perf_id, emp_id, review_period_start, review_period_end, rating_score, goal_met_percentage) VALUES (3, 103, '2023-01-01', '2023-12-31', 4, 88.00);
INSERT INTO employee_performance (perf_id, emp_id, review_period_start, review_period_end, rating_score, goal_met_percentage) VALUES (4, 104, '2023-01-01', '2023-12-31', 5, 95.00);
INSERT INTO employee_performance (perf_id, emp_id, review_period_start, review_period_end, rating_score, goal_met_percentage) VALUES (5, 105, '2023-01-01', '2023-12-31', 3, 75.00);
INSERT INTO project_assignments (assignment_id, project_name, emp_id, assigned_date, project_status) VALUES (1, 'Cloud Migration', 101, '2024-01-10', 'In Progress');
INSERT INTO project_assignments (assignment_id, project_name, emp_id, assigned_date, project_status) VALUES (2, 'Q1 Campaign', 102, '2024-01-15', 'Active');
INSERT INTO project_assignments (assignment_id, project_name, emp_id, assigned_date, project_status) VALUES (3, 'Sales Automation', 103, '2024-02-01', 'Planned');
INSERT INTO project_assignments (assignment_id, project_name, emp_id, assigned_date, project_status) VALUES (4, 'Container Security', 104, '2024-02-05', 'Active');
INSERT INTO project_assignments (assignment_id, project_name, emp_id, assigned_date, project_status) VALUES (5, 'New Hire Portal', 105, '2024-02-10', 'In Progress');
ALTER TABLE department_budgets ADD COLUMN region_office_manager VARCHAR(150);
ALTER TABLE employee_records ADD COLUMN home_address TEXT;
ALTER TABLE project_assignments ADD COLUMN client_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE system_configurations ADD COLUMN deprecated_at TIMESTAMP;
UPDATE system_configurations SET is_active = false WHERE key_name = 'max_connections';
UPDATE department_budgets SET annual_budget = annual_budget * 1.05 WHERE fiscal_year = 2024;
UPDATE employee_records SET job_title = 'Principal Developer' WHERE emp_id = 101;
UPDATE project_assignments SET project_status = 'Completed' WHERE assignment_id = 1;
UPDATE employee_performance SET reviewer_comments = 'Exceeded expectations in all areas' WHERE perf_id = 1;
DELETE FROM audit_logs WHERE severity_level < 1;
DELETE FROM project_assignments WHERE project_status = 'Cancelled';
DELETE FROM employee_records WHERE email_address LIKE '%test.com';
DELETE FROM department_budgets WHERE annual_budget = 0;
DELETE FROM system_configurations WHERE key_name = 'temp_key';
INSERT INTO audit_logs (event_name, event_time, actor_name, severity_level) VALUES ('TABLE_MODIFIED', CURRENT_TIMESTAMP, 'DB_ADMIN', 1);
INSERT INTO audit_logs (event_name, event_time, actor_name, severity_level) VALUES ('USER_CREATED', CURRENT_TIMESTAMP, 'SYSTEM', 2);
INSERT INTO audit_logs (event_name, event_time, actor_name, severity_level) VALUES ('BUDGET_UPDATED', CURRENT_TIMESTAMP, 'FINANCE_APP', 3);
INSERT INTO audit_logs (event_name, event_time, actor_name, severity_level) VALUES ('RECORD_INSERTED', CURRENT_TIMESTAMP, 'HR_APP', 1);
INSERT INTO audit_logs (event_name, event_time, actor_name, severity_level) VALUES ('CONFIG_CHANGED', CURRENT_TIMESTAMP, 'ADMIN_USER', 2);
INSERT INTO audit_logs (event_name, event_time, actor_name, severity_level) VALUES ('PROJECT_CLOSED', CURRENT_TIMESTAMP, 'PROJECT_MGR', 1);
INSERT INTO audit_logs (event_name, event_time, actor_name, severity_level) VALUES ('PASSWORD_RESET', CURRENT_TIMESTAMP, 'SECURITY_OFFICER', 5);
INSERT INTO audit_logs (event_name, event_time, actor_name, severity_level) VALUES ('DB_CLEANUP', CURRENT_TIMESTAMP, 'CRON_JOB', 1);
INSERT INTO audit_logs (event_name, event_time, actor_name, severity_level) VALUES ('ROLE_ASSIGNED', CURRENT_TIMESTAMP, 'ADMIN_USER', 4);
INSERT INTO audit_logs (event_name, event_time, actor_name, severity_level) VALUES ('DATA_ARCHIVED', CURRENT_TIMESTAMP, 'SYSTEM', 2)