DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE employee_profiles (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    years_experience INTEGER,
    remote_eligible BOOLEAN DEFAULT FALSE,
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_profiles(emp_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    description TEXT,
    allocated_hours INTEGER,
    phase_code VARCHAR(5)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_description VARCHAR(100),
    join_date DATE DEFAULT CURRENT_DATE,
    contribution_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    due_date DATE,
    estimated_duration_days INTEGER,
    completion_status VARCHAR(50),
    complexity_score INTEGER,
    notes TEXT,
    dependency_task_id INTEGER REFERENCES project_tasks(task_id)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, dept_code, office_location, budget) VALUES (1, 'Engineering', 'ENG', 'Floor 1', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, office_location, budget) VALUES (2, 'Marketing', 'MKT', 'Floor 2', 250000.00);
INSERT INTO employee_profiles (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 95000, 1);
INSERT INTO employee_profiles (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-05-15', 80000, 1);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority_level) VALUES (5001, 'Cloud Migration', '2023-06-01', 101, 'active', 3);
INSERT INTO project_members (member_id, project_id, emp_id, role_description, contribution_percentage) VALUES (1, 5001, 102, 'Lead Developer', 100);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, completion_status, complexity_score) VALUES (9001, 5001, 'Infrastructure Setup', 102, '2023-08-01', 'pending', 8);

ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_weight REAL DEFAULT 1.0;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE employee_profiles ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE employee_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE departments ADD COLUMN secondary_office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN bonus_tier INTEGER DEFAULT 0;
ALTER TABLE employee_profiles ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archival_date DATE;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN previous_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage REAL DEFAULT 0.0;
ALTER TABLE departments ADD COLUMN headcount_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_project_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN termination_date DATE;
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN access_restricted BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_man_hours INTEGER;
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN vehicle_registration VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_billing_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_task_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_card_number VARCHAR(50);