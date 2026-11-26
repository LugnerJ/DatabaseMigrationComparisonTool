DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name TEXT NOT NULL,
    country_code CHAR(2),
    established_date DATE,
    tax_identifier TEXT,
    contact_email TEXT,
    internal_rating INT,
    is_active BOOLEAN DEFAULT TRUE,
    region_code TEXT,
    headquarters_city TEXT
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name TEXT NOT NULL,
    dept_code TEXT,
    floor_number INT,
    budget_allocation NUMERIC(15, 2),
    manager_name TEXT,
    extension_number TEXT,
    office_capacity INT,
    is_virtual BOOLEAN DEFAULT FALSE
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name TEXT,
    last_name TEXT,
    email_address TEXT,
    birth_date DATE,
    hire_date DATE,
    job_title TEXT,
    salary_grade INT,
    emergency_contact TEXT
);

CREATE TABLE department_staff (
    staff_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description TEXT,
    start_date DATE,
    end_date DATE,
    is_full_time BOOLEAN,
    shift_pattern TEXT,
    clearance_level INT,
    is_lead BOOLEAN
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name TEXT,
    start_date DATE,
    estimated_end_date DATE,
    priority_level INT,
    budget_limit NUMERIC(15, 2),
    lead_manager TEXT,
    status_code TEXT,
    is_confidential BOOLEAN,
    tags TEXT
);

CREATE TABLE project_details (
    detail_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    description TEXT,
    technical_specs TEXT,
    required_skills TEXT,
    hardware_reqs TEXT,
    software_reqs TEXT,
    compliance_rules TEXT,
    risk_assessment TEXT,
    quality_standards TEXT
);

CREATE TABLE project_milestones (
    milestone_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name TEXT,
    due_date DATE,
    completion_percentage INT,
    notes TEXT,
    approved_by TEXT,
    is_critical BOOLEAN,
    resource_units INT,
    status TEXT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    assigned_hours INT,
    is_primary_lead BOOLEAN,
    task_description TEXT,
    start_date DATE,
    end_date DATE,
    performance_rating INT,
    approval_code TEXT
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON organizations TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON department_staff TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_details TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON organizations TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON department_staff TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_details TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

ALTER TABLE organizations ADD COLUMN legacy_system_id TEXT;
ALTER TABLE departments ADD COLUMN facility_id TEXT;
ALTER TABLE employees ADD COLUMN social_security_hash TEXT;
ALTER TABLE department_staff ADD COLUMN access_token TEXT;
ALTER TABLE projects ADD COLUMN sponsor_department_id INT;
ALTER TABLE project_details ADD COLUMN encryption_mode TEXT;
ALTER TABLE project_milestones ADD COLUMN validation_checksum TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_center_code TEXT;

INSERT INTO organizations VALUES (1, 'Global Corp', 'US', '1990-01-01', 'TAX123', 'info@global.com', 5, TRUE, 'NA', 'NY');
INSERT INTO departments VALUES (1, 1, 'Engineering', 'ENG01', 5, 500000.00, 'John Doe', '555-0101', 20, FALSE);
INSERT INTO employees VALUES (1, 1, 'Alice', 'Smith', 'alice@company.com', '1985-05-15', '2010-06-01', 'Senior Dev', 10, 'Bob Smith');
INSERT INTO projects VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 1, 100000.00, 'Jane Doe', 'ACTIVE', FALSE, 'AI,ML');
INSERT INTO project_milestones VALUES (1, 1, 'Initial Design', '2023-03-01', 100, 'Completed', 'Manager', TRUE, 10, 'DONE');
INSERT INTO project_assignments VALUES (1, 1, 1, 40, TRUE, 'Lead Architect', '2023-01-01', '2023-12-31', 5, 'APP001');

SELECT count(*) FROM organizations;
SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_milestones;
SELECT count(*) FROM project_assignments;

COMMENT ON TABLE organizations IS 'Main organizational structure data';
COMMENT ON TABLE departments IS 'Departmental breakdown within organizations';
COMMENT ON TABLE employees IS 'Full employee registry';
COMMENT ON TABLE projects IS 'Active project definitions';
COMMENT ON TABLE project_milestones IS 'Checkpoints for project tracking';
COMMENT ON TABLE project_assignments IS 'Mapping of employees to project tasks';

SELECT * FROM organizations;
SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM project_milestones;
SELECT * FROM project_assignments;