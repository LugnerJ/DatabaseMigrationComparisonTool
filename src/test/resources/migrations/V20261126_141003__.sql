DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, UPDATE ON tasks TO staff_user;

INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 500000, 'New York');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'Marketing', 200000, 'Chicago');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (3, 'Human Resources', 100000, 'San Francisco');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (1, 'John', 'Doe', 'john@example.com', '2020-01-01', 80000, 1, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (2, 'Jane', 'Smith', 'jane@example.com', '2021-02-15', 90000, 1, 'Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (3, 'Bob', 'Brown', 'bob@example.com', '2019-05-20', 60000, 2, 'Designer');

INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 100000, 'active');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status) VALUES (2, 'Brand Refresh', '2023-06-01', '2023-11-30', 50000, 'in-progress');

INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours, deadline) VALUES (1, 1, 'Database Setup', 'Setup initial PG cluster', 1, 20, '2023-02-01 17:00:00');
INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours, deadline) VALUES (2, 1, 'API Design', 'Define REST interfaces', 2, 40, '2023-03-01 17:00:00');
INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours, deadline) VALUES (3, 2, 'Logo Design', 'Update corporate logo', 1, 30, '2023-07-01 17:00:00');

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role) VALUES (1, 1, 1, 'Backend Dev');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role) VALUES (2, 2, 1, 'Project Lead');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role) VALUES (3, 3, 2, 'Creative Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE employees ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(200);
ALTER TABLE employees ADD COLUMN address_line2 VARCHAR(200);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE tasks ADD COLUMN milestone_date DATE;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN feedback TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE employees ADD COLUMN language_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN risk_assessment VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_domain VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_gate_passed BOOLEAN;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN kpi_metric VARCHAR(100);
ALTER TABLE tasks ADD COLUMN recurring_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE projects ADD COLUMN project_color VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN work_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_manager VARCHAR(100);
ALTER TABLE tasks ADD COLUMN original_due_date DATE;
ALTER TABLE projects ADD COLUMN access_group VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE tasks ADD COLUMN complexity_factor FLOAT;
ALTER TABLE projects ADD COLUMN license_key VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE tasks ADD COLUMN task_type_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN performance_score INTEGER;
ALTER TABLE tasks ADD COLUMN bug_report_id INTEGER;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE tasks ADD COLUMN automation_script_id INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN task_reference_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_documentation_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN time_zone_offset INTEGER;
ALTER TABLE tasks ADD COLUMN owner_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN dashboard_visibility BOOLEAN;
ALTER TABLE tasks ADD COLUMN audit_log_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE tasks ADD COLUMN status_update_frequency VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20)