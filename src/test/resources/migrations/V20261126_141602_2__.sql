DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Human Resources', 'Building B', 100000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Building C', 250000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Finance', 'Building A', 300000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Sales', 'Building D', 150000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, 90000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Bob', 'Brown', 'bbrown@corp.com', 2, 60000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (104, 'Alice', 'White', 'awhite@corp.com', 3, 70000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (105, 'Charlie', 'Davis', 'cdavis@corp.com', 4, 80000);

INSERT INTO projects (project_id, project_name, start_date, status, manager_id) VALUES (1, 'Alpha Upgrade', '2023-01-01', 'active', 101);
INSERT INTO projects (project_id, project_name, start_date, status, manager_id) VALUES (2, 'Beta Launch', '2023-06-01', 'active', 102);
INSERT INTO projects (project_id, project_name, start_date, status, manager_id) VALUES (3, 'Gamma Migration', '2024-01-01', 'planned', 105);

INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (1, 1, 'Refactor DB', 1, 40);
INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (2, 1, 'UI Update', 2, 20);
INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (3, 2, 'Market Analysis', 1, 30);
INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (4, 3, 'Audit logs', 3, 15);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name) VALUES (1, 101, 1, 'Lead');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name) VALUES (2, 102, 1, 'Developer');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name) VALUES (3, 104, 2, 'Marketing Lead');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name) VALUES (4, 105, 3, 'Finance Advisor');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN skill_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE employees ADD COLUMN remote_status BOOLEAN;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN testing_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN primary_responsibility VARCHAR(100);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(30);
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE departments ADD COLUMN climate_control BOOLEAN;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(20);
ALTER TABLE tasks ADD COLUMN issue_tracking_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN mentor_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN;
ALTER TABLE departments ADD COLUMN is_public_access BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN total_desk_count INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE tasks ADD COLUMN quality_assurance_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level_required VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN area_in_sqft INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN automated_testing BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN workflow_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN has_emergency_exit BOOLEAN;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN seniority_level INTEGER;
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE projects ADD COLUMN technical_stack VARCHAR(255);
ALTER TABLE tasks ADD COLUMN architecture_document_ref VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_accrued NUMERIC(5,1);
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN rollback_plan_ref VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN performance_rating_final INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE employees ADD COLUMN next_of_kin VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN;
ALTER TABLE departments ADD COLUMN ventilation_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN approval_signature_ref VARCHAR(100);
ALTER TABLE tasks ADD COLUMN maintenance_interval_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes_on_performance TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN fire_safety_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN membership_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN restricted_access BOOLEAN;
ALTER TABLE projects ADD COLUMN contract_id_ref VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(15,2);
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE employees ADD COLUMN retirement_date DATE;
ALTER TABLE employees ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE departments ADD COLUMN occupancy_limit INTEGER;
ALTER TABLE projects ADD COLUMN phase_completion_date DATE;
ALTER TABLE tasks ADD COLUMN impact_analysis_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN special_access_code VARCHAR(20)