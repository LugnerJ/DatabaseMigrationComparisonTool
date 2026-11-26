DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_metrics;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE employee_performance_metrics (
    metric_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    review_date DATE,
    technical_score INTEGER,
    leadership_score INTEGER,
    communication_score INTEGER,
    comments TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    execution_time TIMESTAMP
);
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 88000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Diana', 'Prince', 'diana@company.com', '2022-07-19', 82000);
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, status) VALUES (2, 'Security Audit', '2023-06-01', '2023-09-01', 'Completed');
INSERT INTO project_assignments (employee_id, project_name, start_date, end_date, status) VALUES (3, 'Hiring Campaign', '2023-02-15', '2023-05-15', 'Completed');
INSERT INTO employee_performance_metrics (employee_id, review_date, technical_score, leadership_score, communication_score) VALUES (1, '2023-12-01', 9, 8, 9);
INSERT INTO employee_performance_metrics (employee_id, review_date, technical_score, leadership_score, communication_score) VALUES (2, '2023-12-01', 8, 7, 8);
INSERT INTO audit_logs (table_name, action_type, executed_by, execution_time) VALUES ('employees', 'INSERT', 'admin', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (table_name, action_type, executed_by, execution_time) VALUES ('departments', 'INSERT', 'admin', CURRENT_TIMESTAMP);
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance_metrics TO application_user;
GRANT SELECT ON audit_logs TO application_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_allocated NUMERIC(12, 2);
ALTER TABLE employee_performance_metrics ADD COLUMN training_recommendations TEXT;
ALTER TABLE employee_performance_metrics ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE audit_logs ADD COLUMN query_text TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE employees RENAME COLUMN remote_work_eligibility TO is_remote_eligible;
ALTER TABLE departments RENAME COLUMN head_of_department TO dept_manager;
ALTER TABLE project_assignments RENAME COLUMN budget_allocated TO project_budget;
ALTER TABLE audit_logs RENAME COLUMN severity_level TO log_level;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(64);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN complexity_index INTEGER;
ALTER TABLE project_assignments ADD COLUMN technology_stack TEXT;
ALTER TABLE employee_performance_metrics ADD COLUMN next_review_due_date DATE;
ALTER TABLE employee_performance_metrics ADD COLUMN improvement_areas TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender_identity VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN milestone_description TEXT;
ALTER TABLE project_assignments ADD COLUMN phase_identifier VARCHAR(50);
ALTER TABLE employee_performance_metrics ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN session_token VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN internal_request_id UUID;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE project_assignments ADD COLUMN kpi_target_value NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN external_client_name VARCHAR(255);
ALTER TABLE employee_performance_metrics ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN career_path_trajectory VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN hardware_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN browser_fingerprint VARCHAR(255);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN rehirable_status BOOLEAN;
ALTER TABLE departments ADD COLUMN site_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN secondary_contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN sustainability_impact_rating INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN soft_skills_evaluation TEXT;
ALTER TABLE employee_performance_metrics ADD COLUMN hard_skills_evaluation TEXT;
ALTER TABLE audit_logs ADD COLUMN latency_milliseconds INTEGER;
ALTER TABLE audit_logs ADD COLUMN success_status BOOLEAN;
ALTER TABLE employees ADD COLUMN educational_background TEXT;
ALTER TABLE employees ADD COLUMN certifications_held TEXT;
ALTER TABLE departments ADD COLUMN internal_rating VARCHAR(10);
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_allocation_percentage NUMERIC(5, 2);
ALTER TABLE employee_performance_metrics ADD COLUMN self_assessment_text TEXT;
ALTER TABLE employee_performance_metrics ADD COLUMN promotion_readiness_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN server_node_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN cloud_region VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN governance_policy_version VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN legal_clearance_status BOOLEAN;
ALTER TABLE employee_performance_metrics ADD COLUMN diversity_inclusion_score INTEGER;
ALTER TABLE employee_performance_metrics ADD COLUMN teamwork_index INTEGER;
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(128);
ALTER TABLE audit_logs ADD COLUMN span_id VARCHAR(64)