DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_records;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_records (
    record_id SERIAL PRIMARY KEY,
    legal_name TEXT NOT NULL,
    tax_identifier TEXT UNIQUE,
    founded_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    annual_revenue NUMERIC(20, 2),
    headquarters_address TEXT,
    industry_sector TEXT,
    notes TEXT,
    compliance_status TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    cost_center_code TEXT UNIQUE,
    manager_name TEXT,
    budget_allocation NUMERIC(15, 2),
    is_operational BOOLEAN DEFAULT TRUE,
    location_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email_address TEXT UNIQUE,
    hire_date DATE,
    salary_level INTEGER,
    job_title TEXT,
    is_remote BOOLEAN DEFAULT FALSE,
    emergency_contact TEXT,
    security_clearance_level INTEGER,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    priority_index INTEGER,
    budget_limit NUMERIC(15, 2),
    project_status TEXT,
    documentation_url TEXT,
    internal_ref_id TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date DATE,
    assigned_to_emp_id INTEGER REFERENCES employee_profiles(emp_id),
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    task_notes TEXT,
    milestone_marker BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_name TEXT,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    assigned_on DATE,
    review_status TEXT
);

GRANT SELECT, INSERT, UPDATE ON company_records TO service_admin;
GRANT SELECT, INSERT, UPDATE ON departments TO service_admin;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO service_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_admin;

GRANT SELECT ON company_records TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employee_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE employee_profiles ADD COLUMN internal_rank TEXT;
ALTER TABLE employee_profiles ADD COLUMN full_name TEXT;
ALTER TABLE employee_profiles ADD COLUMN benefits_eligibility BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN office_building_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN payroll_id TEXT;
ALTER TABLE departments ADD COLUMN regional_office_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_emp_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN owner_dept_code TEXT;
ALTER TABLE projects ADD COLUMN resource_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours_required INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_set_required TEXT;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN peer_review_score INTEGER;
ALTER TABLE company_records ADD COLUMN registrar_agency TEXT;
ALTER TABLE company_records ADD COLUMN incorporation_state TEXT;
ALTER TABLE company_records ADD COLUMN stock_ticker_symbol TEXT;
ALTER TABLE company_records ADD COLUMN board_member_count INTEGER;
ALTER TABLE company_records ADD COLUMN fiscal_year_end_month INTEGER;

INSERT INTO departments (dept_name, cost_center_code) VALUES ('Engineering', 'ENG-101');
INSERT INTO departments (dept_name, cost_center_code) VALUES ('Sales', 'SAL-202');
INSERT INTO departments (dept_name, cost_center_code) VALUES ('Marketing', 'MKT-303');
INSERT INTO employee_profiles (first_name, last_name, email_address) VALUES ('John', 'Doe', 'john.doe@company.com');
INSERT INTO employee_profiles (first_name, last_name, email_address) VALUES ('Jane', 'Smith', 'jane.smith@company.com');
INSERT INTO projects (project_name, project_status) VALUES ('Alpha Migration', 'IN_PROGRESS');
INSERT INTO project_tasks (task_description, is_completed) VALUES ('Configure Database', FALSE);
INSERT INTO project_assignments (role_name, is_lead) VALUES ('Backend Engineer', TRUE);
INSERT INTO company_records (legal_name, tax_identifier) VALUES ('Acme Corp', 'TAX-999-000');