DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER DEFAULT 1,
    status VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    description TEXT,
    hours_estimated INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Human Resources', 'London', 1200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Tokyo', 2500000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice.s@corp.com', '2020-01-15', 95000.00, 1, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob.j@corp.com', '2021-03-22', 82000.00, 1, 'Software Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie.b@corp.com', '2019-06-10', 75000.00, 2, 'HR Specialist');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (501, 'Cloud Migration', '2024-01-01', '2024-12-31', 101, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (502, 'Website Overhaul', '2024-02-01', '2024-06-01', 101, 'Planning');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, hours_estimated) VALUES (1001, 501, 'Setup AWS environment', 102, '2024-02-15', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, hours_estimated) VALUES (1002, 501, 'Data migration testing', 102, '2024-03-01', 80);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (9001, 501, 102, 'Backend Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (9002, 502, 102, 'UI Designer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_notes TEXT;
ALTER TABLE employees ALTER COLUMN job_title TYPE VARCHAR(100);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(255);
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN skill_set VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_office_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN total_hours_reported NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN developer_comments TEXT;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN governance_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_work_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE project_assignments ADD COLUMN cost_allocation_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN requires_vpn BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN archieved_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_weighting NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE departments ADD COLUMN department_website TEXT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN regulatory_body_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_vendor_id INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN weekly_hours_limit INTEGER;
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN dashboard_color VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN workflow_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_overtime_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head_signature_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_annual_review_date DATE;
ALTER TABLE projects ADD COLUMN retention_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_access_token VARCHAR(100);