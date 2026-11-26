DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS employee_user;

CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    tax_id VARCHAR(50),
    hq_address TEXT,
    contact_email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_name VARCHAR(255),
    internal_code VARCHAR(20) UNIQUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    job_title VARCHAR(100),
    salary INTEGER,
    phone_number VARCHAR(20),
    is_contractor BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_rank INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assignment_start DATE,
    assignment_end DATE
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON organizations TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON organizations TO employee_user;
GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO employee_user;
GRANT SELECT, INSERT ON task_comments TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(500);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN requires_security_clearance BOOLEAN;
ALTER TABLE departments ADD COLUMN regional_office_head VARCHAR(255);
ALTER TABLE departments ADD COLUMN facility_sq_ft INTEGER;
ALTER TABLE departments ADD COLUMN is_satellite_office BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_contact_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN business_unit_id VARCHAR(50);
ALTER TABLE organizations ADD COLUMN registration_number VARCHAR(100);
ALTER TABLE organizations ADD COLUMN parent_corp_name VARCHAR(255);
ALTER TABLE organizations ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE organizations ADD COLUMN legal_jurisdiction VARCHAR(100);
ALTER TABLE organizations ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_reference VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN billable_rate_override INTEGER;
ALTER TABLE project_assignments ADD COLUMN vacation_approval_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead_role BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hardware_provisioned BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;