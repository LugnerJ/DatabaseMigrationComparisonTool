DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name TEXT NOT NULL,
    industry TEXT,
    founded_date DATE,
    tax_id TEXT UNIQUE
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name TEXT NOT NULL,
    floor_number INTEGER,
    budget_code TEXT
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    hours_allocated INTEGER,
    status TEXT
);
CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE NOT NULL,
    rating INTEGER,
    comments TEXT,
    reviewer_name TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name TEXT,
    operation_type TEXT,
    occured_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    username TEXT
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON organizations TO application_user;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;
GRANT SELECT ON organizations TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
GRANT SELECT ON employee_performance TO reporting_user;
INSERT INTO organizations (org_name, industry, founded_date, tax_id) VALUES ('Tech Corp', 'Software', '2010-01-01', 'TX-9988');
INSERT INTO departments (org_id, dept_name, floor_number, budget_code) VALUES (1, 'Engineering', 5, 'BUD-001');
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@tech.com', 85000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@tech.com', 95000);
INSERT INTO project_assignments (emp_id, project_name, start_date, hours_allocated, status) VALUES (1, 'Alpha', '2023-01-01', 40, 'ACTIVE');
INSERT INTO project_assignments (emp_id, project_name, start_date, hours_allocated, status) VALUES (2, 'Beta', '2023-02-01', 50, 'COMPLETED');
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (1, '2023-12-01', 5, 'Excellent work', 'Manager A');
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewer_name) VALUES (2, '2023-12-01', 4, 'Solid contribution', 'Manager A');
INSERT INTO audit_logs (table_name, operation_type, username) VALUES ('employees', 'INSERT', 'admin');
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE project_assignments ADD COLUMN priority_level TEXT;
ALTER TABLE project_assignments ADD COLUMN estimated_completion_date DATE;
ALTER TABLE organizations ADD COLUMN ceo_name TEXT;
ALTER TABLE organizations ADD COLUMN headquarters_city TEXT;
ALTER TABLE organizations ADD COLUMN is_public BOOLEAN;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN office_region TEXT;
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE employee_performance ADD COLUMN training_recommendations TEXT;
ALTER TABLE audit_logs ADD COLUMN client_ip TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id TEXT;
ALTER TABLE organizations ADD COLUMN annual_revenue NUMERIC(20, 2);
ALTER TABLE organizations ADD COLUMN registration_number TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN nationality TEXT;
ALTER TABLE employees ADD COLUMN education_level TEXT;
ALTER TABLE departments ADD COLUMN internal_mail_stop TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN stakeholder_name TEXT;
ALTER TABLE employee_performance ADD COLUMN improvement_areas TEXT;
ALTER TABLE employee_performance ADD COLUMN skills_gained TEXT;
ALTER TABLE audit_logs ADD COLUMN server_name TEXT;
ALTER TABLE audit_logs ADD COLUMN request_id TEXT;
ALTER TABLE organizations ADD COLUMN website_url TEXT;
ALTER TABLE organizations ADD COLUMN duns_number TEXT;
ALTER TABLE employees ADD COLUMN bank_account_number TEXT;
ALTER TABLE employees ADD COLUMN social_security_last_four TEXT;
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_id TEXT;
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN tech_stack_tags TEXT;
ALTER TABLE employee_performance ADD COLUMN peers_feedback TEXT;
ALTER TABLE employee_performance ADD COLUMN promotion_eligibility BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN error_code TEXT;
ALTER TABLE audit_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE organizations ADD COLUMN primary_market_region TEXT;
ALTER TABLE organizations ADD COLUMN parent_company_name TEXT;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE employees ADD COLUMN visa_status TEXT;
ALTER TABLE departments ADD COLUMN lab_access_required BOOLEAN;
ALTER TABLE departments ADD COLUMN facility_name TEXT;
ALTER TABLE project_assignments ADD COLUMN client_id TEXT;
ALTER TABLE project_assignments ADD COLUMN sprint_velocity_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN goal_attainment_percentage NUMERIC(5, 2);
ALTER TABLE employee_performance ADD COLUMN mentoring_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_agent_info TEXT;
ALTER TABLE audit_logs ADD COLUMN query_plan_hash TEXT;
ALTER TABLE organizations ADD COLUMN stock_ticker_symbol TEXT;
ALTER TABLE organizations ADD COLUMN incorporation_state TEXT;
ALTER TABLE employees ADD COLUMN emergency_medical_info TEXT;
ALTER TABLE employees ADD COLUMN dietary_preferences TEXT;
ALTER TABLE departments ADD COLUMN shift_pattern TEXT;
ALTER TABLE departments ADD COLUMN floor_access_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN documentation_url TEXT;
ALTER TABLE project_assignments ADD COLUMN repo_link TEXT;
ALTER TABLE employee_performance ADD COLUMN certification_earned TEXT;
ALTER TABLE employee_performance ADD COLUMN career_path_notes TEXT;
ALTER TABLE audit_logs ADD COLUMN database_version TEXT;
ALTER TABLE audit_logs ADD COLUMN node_id INTEGER;
INSERT INTO audit_logs (table_name, operation_type, username) VALUES ('schema_migration', 'UPDATE', 'system_admin')