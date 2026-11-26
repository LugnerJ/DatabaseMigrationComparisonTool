DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS app_user_1;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    office_phone VARCHAR(20),
    emergency_contact VARCHAR(100),
    ssn_hash VARCHAR(64)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20),
    priority_level INTEGER,
    budget_allocated INTEGER,
    description TEXT,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN,
    complexity_score INTEGER,
    hours_estimated NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    start_date DATE,
    end_date DATE,
    is_primary BOOLEAN,
    allocation_percentage INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;

GRANT manager_role TO app_user_1;

INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (1, 'Engineering', 'NYC', 500000);
INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (2, 'Design', 'SF', 250000);
INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (3, 'Marketing', 'LON', 300000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@corp.com', 1, '2020-01-15', 120000, 'Lead Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (104, 'Diana', 'Prince', 'diana@corp.com', 3, '2022-06-10', 110000, 'Manager');

INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority_level, budget_allocated) VALUES (1, 'Apollo', '2023-01-01', 101, 'Active', 1, 100000);

ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN internal_review_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN secondary_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN infrastructure_cost NUMERIC(12,2);

ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN building_access_code VARCHAR(15);
ALTER TABLE employees ADD COLUMN payroll_group VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;

ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_capacity INTEGER;
ALTER TABLE departments ADD COLUMN compliance_rating INTEGER;
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE departments ADD COLUMN budget_type VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automation_level INTEGER;

ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN contract_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_clearance_verified BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN primary_location VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN reporting_line VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_level INTEGER;

COMMENT ON TABLE employees IS 'Stores all company personnel data';
COMMENT ON TABLE projects IS 'Stores all enterprise project structures';
COMMENT ON TABLE departments IS 'Organizational structure data';
COMMENT ON TABLE project_tasks IS 'Granular task tracking for projects';
COMMENT ON TABLE project_assignments IS 'Mapping of employees to various projects';

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_assign_emp ON project_assignments(emp_id);
CREATE INDEX idx_assign_project ON project_assignments(project_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_due ON project_tasks(due_date);
CREATE INDEX idx_emp_hire ON employees(hire_date);
CREATE INDEX idx_projects_start ON projects(start_date);
CREATE INDEX idx_tasks_completed ON project_tasks(is_completed);
CREATE INDEX idx_assignments_role ON project_assignments(role_description);
CREATE INDEX idx_departments_loc ON departments(location_code);
CREATE INDEX idx_employees_active ON employees(active);
CREATE INDEX idx_projects_priority ON projects(priority_level);
CREATE INDEX idx_tasks_complexity ON project_tasks(complexity_score);
CREATE INDEX idx_assignments_primary ON project_assignments(is_primary);
CREATE INDEX idx_dept_budget ON departments(budget)