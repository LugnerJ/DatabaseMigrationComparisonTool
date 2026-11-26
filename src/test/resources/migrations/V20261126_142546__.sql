DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS service_user;

CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    org_name TEXT NOT NULL,
    industry TEXT,
    founded_year INTEGER,
    tax_id TEXT UNIQUE
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    dept_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location_city TEXT
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    first_name TEXT,
    last_name TEXT,
    email TEXT UNIQUE,
    hire_date DATE,
    salary_level INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    project_title TEXT NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    status TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    emp_id INTEGER REFERENCES employee_profiles(id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employee_profiles(id),
    task_name TEXT,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE service_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;

GRANT SELECT ON organizations TO service_user;
GRANT SELECT ON departments TO service_user;
GRANT SELECT ON projects TO service_user;

INSERT INTO organizations (org_name, industry, founded_year, tax_id) VALUES ('Global Tech Solutions', 'Technology', 2010, 'TAX-99887766');
INSERT INTO departments (org_id, dept_name, budget, location_city) VALUES (1, 'Engineering', 5000000.00, 'San Francisco');
INSERT INTO departments (org_id, dept_name, budget, location_city) VALUES (1, 'Marketing', 2000000.00, 'New York');
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, hire_date, salary_level) VALUES (1, 'Alice', 'Smith', 'alice.smith@gts.com', '2015-06-01', 5);
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, hire_date, salary_level) VALUES (1, 'Bob', 'Jones', 'bob.jones@gts.com', '2018-03-15', 4);
INSERT INTO projects (dept_id, project_title, start_date, estimated_end_date, status) VALUES (1, 'Database Migration', '2023-01-01', '2024-12-31', 'Active');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, is_completed) VALUES (1, 2, 'Setup Tables', 1, TRUE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, is_completed) VALUES (1, 2, 'Define Constraints', 2, FALSE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, is_completed) VALUES (1, 1, 'Review Schema', 1, FALSE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, is_completed) VALUES (1, 2, 'Write Documentation', 3, FALSE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, is_completed) VALUES (1, 1, 'Deploy Migration', 1, FALSE);

ALTER TABLE organizations ADD COLUMN contact_email TEXT;
ALTER TABLE organizations ADD COLUMN office_phone TEXT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_profiles ADD COLUMN job_title TEXT;

UPDATE organizations SET contact_email = 'contact@gts.com', office_phone = '555-0101' WHERE org_name = 'Global Tech Solutions';
UPDATE departments SET internal_code = 'ENG-001' WHERE dept_name = 'Engineering';
UPDATE projects SET budget_allocation = 150000.00 WHERE project_title = 'Database Migration';
UPDATE project_tasks SET estimated_hours = 10 WHERE task_name = 'Setup Tables';
UPDATE employee_profiles SET job_title = 'Software Architect' WHERE first_name = 'Alice';

ALTER TABLE employee_profiles ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE organizations ADD COLUMN headquarter_address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_members ADD COLUMN join_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

UPDATE projects SET priority_level = 1 WHERE status = 'Active';
UPDATE project_tasks SET complexity_score = 5 WHERE priority = 1;
UPDATE departments SET manager_id = 1 WHERE dept_name = 'Engineering';

ALTER TABLE organizations ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region_code INTEGER;
ALTER TABLE employee_profiles ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_members ADD COLUMN assigned_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;

UPDATE projects SET project_lead_id = 1 WHERE project_title = 'Database Migration';
UPDATE employee_profiles SET skill_set = 'SQL, Java, Python' WHERE first_name = 'Alice';
UPDATE project_tasks SET blocker_task_id = 1 WHERE task_name = 'Define Constraints';

ALTER TABLE organizations ADD COLUMN registration_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN internal_id_number TEXT;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE organizations SET registration_date = '2010-01-01' WHERE org_name = 'Global Tech Solutions';
UPDATE projects SET target_market = 'Enterprise' WHERE project_title = 'Database Migration';
UPDATE project_members SET hourly_rate = 75.50 WHERE role_description = 'Developer';

ALTER TABLE organizations ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN visibility_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN current_phase TEXT;
ALTER TABLE project_members ADD COLUMN contract_type TEXT;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;

UPDATE projects SET current_phase = 'Development' WHERE project_title = 'Database Migration';
UPDATE project_tasks SET progress_percentage = 50 WHERE is_completed = FALSE;
UPDATE employee_profiles SET last_review_date = '2023-12-01' WHERE first_name = 'Alice';

ALTER TABLE organizations ADD COLUMN website_url TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employee_profiles ADD COLUMN active_employee BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;

UPDATE projects SET confidentiality_level = 3 WHERE project_title = 'Database Migration';
UPDATE departments SET floor_number = 4 WHERE dept_name = 'Engineering';
UPDATE employee_profiles SET active_employee = TRUE WHERE email = 'alice.smith@gts.com';

ALTER TABLE organizations ADD COLUMN vat_number TEXT;
ALTER TABLE departments ADD COLUMN building_name TEXT;
ALTER TABLE employee_profiles ADD COLUMN office_extension INTEGER;
ALTER TABLE projects ADD COLUMN primary_technology TEXT;
ALTER TABLE project_members ADD COLUMN full_time_equivalent BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;

UPDATE projects SET primary_technology = 'PostgreSQL' WHERE project_title = 'Database Migration';
UPDATE employee_profiles SET office_extension = 101 WHERE first_name = 'Alice';
UPDATE project_tasks SET sprint_id = 10 WHERE task_name = 'Setup Tables';

ALTER TABLE organizations ADD COLUMN iso_certification_status TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id TEXT;
ALTER TABLE employee_profiles ADD COLUMN training_hours_total INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name TEXT;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;

UPDATE projects SET sponsor_name = 'CEO Office' WHERE project_title = 'Database Migration';
UPDATE departments SET cost_center_id = 'CC-99' WHERE dept_name = 'Engineering';
UPDATE employee_profiles SET training_hours_total = 40 WHERE first_name = 'Alice';

ALTER TABLE organizations ADD COLUMN sector_type TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN home_address_zip TEXT;
ALTER TABLE projects ADD COLUMN budget_currency TEXT;
ALTER TABLE project_members ADD COLUMN reporting_line TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_type TEXT;

UPDATE projects SET budget_currency = 'USD' WHERE project_title = 'Database Migration';
UPDATE departments SET is_remote_friendly = TRUE WHERE dept_name = 'Engineering';
UPDATE project_tasks SET dependency_type = 'Sequential' WHERE task_name = 'Deploy Migration';

ALTER TABLE organizations ADD COLUMN ceo_name TEXT;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE employee_profiles ADD COLUMN blood_type TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category TEXT;

UPDATE organizations SET ceo_name = 'John Doe' WHERE org_name = 'Global Tech Solutions';
UPDATE projects SET risk_assessment_score = 2 WHERE project_title = 'Database Migration';
UPDATE project_tasks SET task_category = 'Technical Debt' WHERE task_name = 'Setup Tables';

ALTER TABLE organizations ADD COLUMN legal_registration_jurisdiction TEXT;
ALTER TABLE departments ADD COLUMN reporting_to_dept_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN preferred_name TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment TEXT;
ALTER TABLE project_members ADD COLUMN certification_level TEXT;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;

UPDATE projects SET deployment_environment = 'Production' WHERE project_title = 'Database Migration';
UPDATE employee_profiles SET preferred_name = 'Ali' WHERE first_name = 'Alice';
UPDATE project_tasks SET error_count = 0 WHERE task_name = 'Setup Tables';

ALTER TABLE organizations ADD COLUMN duns_number TEXT;
ALTER TABLE departments ADD COLUMN internal_fax TEXT;
ALTER TABLE employee_profiles ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE project_members ADD COLUMN clearance_check_date DATE;
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;

UPDATE organizations SET duns_number = '00-11-22-33' WHERE org_name = 'Global Tech Solutions';
UPDATE project_tasks SET qa_passed = TRUE WHERE task_name = 'Setup Tables';
UPDATE employee_profiles SET security_clearance_level = 2 WHERE first_name = 'Alice';