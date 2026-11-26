DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_limit NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT, UPDATE(status, actual_hours) ON project_tasks TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;

GRANT manager_role TO dev_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_assignments ADD COLUMN allocation_pct INTEGER;
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'Junior';
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE projects ALTER COLUMN budget_limit SET DEFAULT 0.00;
ALTER TABLE employees RENAME COLUMN job_title TO employee_role_title;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE departments RENAME COLUMN dept_name TO name;
ALTER TABLE project_tasks RENAME COLUMN task_description TO summary;
ALTER TABLE project_assignments RENAME COLUMN role_name TO project_role;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN mentor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN last_login_date DATE;
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN risk_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE departments ADD COLUMN physical_address TEXT;
ALTER TABLE project_tasks ADD COLUMN assigned_date DATE;
ALTER TABLE project_assignments ADD COLUMN peer_reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN employment_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN skill_tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN workspace_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN legacy_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_work_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN oversight_committee VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_clearance_req VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN executive_sponsor VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(20)