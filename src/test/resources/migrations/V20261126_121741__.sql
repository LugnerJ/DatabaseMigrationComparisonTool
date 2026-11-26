DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);
CREATE TABLE project_details (
    detail_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    milestone_count INTEGER,
    risk_factor FLOAT,
    last_updated TIMESTAMP
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    deadline DATE,
    hours_allocated INTEGER,
    completed_percentage INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assignment_date DATE,
    role_description TEXT,
    is_lead BOOLEAN
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_details TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_details TO data_analyst;
GRANT SELECT ON employee_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 1, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, 2, 'Marketing Lead');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 101, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level) VALUES (2, 'Q4 Campaign', '2023-09-01', '2023-11-30', 'Planned', 102, 2);
INSERT INTO project_details (detail_id, project_id, description, milestone_count, risk_factor, last_updated) VALUES (1, 1, 'Migrating on-prem servers to AWS infrastructure', 5, 0.2, CURRENT_TIMESTAMP);
INSERT INTO project_details (detail_id, project_id, description, milestone_count, risk_factor, last_updated) VALUES (2, 2, 'Targeted social media ads and influencer outreach', 3, 0.1, CURRENT_TIMESTAMP);
INSERT INTO employee_tasks (task_id, emp_id, project_id, task_name, deadline, hours_allocated, completed_percentage) VALUES (1, 101, 1, 'Setup VPC', '2023-02-01', 40, 100);
INSERT INTO employee_tasks (task_id, emp_id, project_id, task_name, deadline, hours_allocated, completed_percentage) VALUES (2, 102, 2, 'Design Banners', '2023-09-15', 20, 50);
INSERT INTO project_assignments (project_id, emp_id, assignment_date, role_description, is_lead) VALUES (1, 101, '2023-01-01', 'Lead Infrastructure Engineer', TRUE);
INSERT INTO project_assignments (project_id, emp_id, assignment_date, role_description, is_lead) VALUES (2, 102, '2023-09-01', 'Project Coordinator', TRUE);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE projects ADD COLUMN version_code VARCHAR(10);
ALTER TABLE project_details ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE employees DROP COLUMN middle_name;
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_tasks ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE projects ADD COLUMN budget_variance NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE project_details ADD COLUMN complexity_score INTEGER;
ALTER TABLE employee_tasks ADD COLUMN status_update_date DATE;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_details ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_details ADD COLUMN document_link VARCHAR(255);
ALTER TABLE employee_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE project_details ADD COLUMN security_level INTEGER;
ALTER TABLE employee_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(30);
ALTER TABLE projects ADD COLUMN completion_criteria TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_details ADD COLUMN kpi_goal VARCHAR(255);
ALTER TABLE employee_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE departments ADD COLUMN access_rights VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE projects ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE project_details ADD COLUMN stakeholder_list VARCHAR(255);
ALTER TABLE employee_tasks ADD COLUMN tags_category VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_details ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN shadow_user_id INTEGER;
ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
ALTER TABLE employees ADD COLUMN work_from_home BOOLEAN;
ALTER TABLE project_details ADD COLUMN audit_notes TEXT;
ALTER TABLE employee_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days INTEGER;
ALTER TABLE project_details ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN utilization_rate FLOAT;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE project_details ADD COLUMN resource_pool_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN assignment_method VARCHAR(30);
ALTER TABLE departments ADD COLUMN org_unit_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE projects ADD COLUMN visibility_flag VARCHAR(10);
ALTER TABLE employees ADD COLUMN ethnic_group VARCHAR(50);
ALTER TABLE project_details ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_hash VARCHAR(64);
ALTER TABLE project_details ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE employee_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50)