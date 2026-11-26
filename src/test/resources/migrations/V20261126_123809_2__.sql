DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    completion_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255)
);

CREATE TABLE employee_departments (
    link_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    effective_date DATE,
    end_date DATE
);

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Building C', 250000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2019-05-20', 95000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', '2021-08-10', 70000, 2);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (501, 'Internal Portal', '2023-06-01', '2024-06-01', 'Planned', 102);

INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, is_completed) VALUES (1001, 500, 'Setup Server', 1, 101, '2023-02-01 10:00:00', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, is_completed) VALUES (1002, 500, 'Data Migration', 2, 102, '2023-03-01 10:00:00', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, is_completed) VALUES (1003, 501, 'Define Requirements', 1, 101, '2023-07-01 10:00:00', FALSE);

INSERT INTO project_milestones (milestone_id, project_id, milestone_name, completion_date) VALUES (2001, 500, 'Architecture Finalized', '2023-01-30');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, completion_date) VALUES (2002, 500, 'Beta Testing', '2023-05-15');

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (3001, 101, 500, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (3002, 102, 500, 'Database Engineer');

INSERT INTO employee_departments (link_id, emp_id, dept_id, effective_date, end_date) VALUES (4001, 101, 1, '2020-01-15', NULL);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_departments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_milestones TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON employee_departments TO data_analyst;

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_milestones ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_departments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employee_departments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE project_milestones ADD COLUMN is_met BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employee_departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN stage_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE employee_departments ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_pct NUMERIC(5,2);
ALTER TABLE employee_departments ADD COLUMN parking_spot VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN audit_stamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN feedback TEXT;
ALTER TABLE employee_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_milestones ADD COLUMN verification_date DATE;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE employee_departments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE project_milestones ADD COLUMN report_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employee_departments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN budget_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN sign_off_date DATE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employee_departments ADD COLUMN remote_access_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN hierarchy_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE employee_departments ADD COLUMN floor_access_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN milestone_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN active_assignment BOOLEAN;
ALTER TABLE employee_departments ADD COLUMN door_access_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN hr_partner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocked_by_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN achievement_score NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN evaluation_date DATE;
ALTER TABLE employee_departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_eligibility_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_reqs TEXT;
ALTER TABLE departments ADD COLUMN business_unit_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN progress_pct INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE employee_departments ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN internal_owner_id INTEGER;
ALTER TABLE departments ADD COLUMN profit_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_update_ts TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN created_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN authorized_by INTEGER;
ALTER TABLE employee_departments ADD COLUMN key_card_number VARCHAR(20)