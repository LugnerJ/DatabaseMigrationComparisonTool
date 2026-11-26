DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation DECIMAL(15, 2)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    base_salary DECIMAL(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER REFERENCES employees(employee_id),
    project_status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    estimated_hours DECIMAL(5, 1)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    assignment_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON tasks TO intern_user;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, base_salary) VALUES (101, 'Alice', 'Smith', 'alice@example.com', 1, 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, base_salary) VALUES (102, 'Bob', 'Jones', 'bob@example.com', 1, 85000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, manager_id, project_status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 101, 'Active');

INSERT INTO tasks (task_id, project_id, task_description, priority_level, assigned_employee_id, estimated_hours) VALUES (5001, 1, 'Database Schema Setup', 1, 102, 40.0);
INSERT INTO tasks (task_id, project_id, task_description, priority_level, assigned_employee_id, estimated_hours) VALUES (5002, 1, 'API Integration', 2, 102, 80.0);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, assignment_date) VALUES (1001, 1, 101, 'Lead', '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, assignment_date) VALUES (1002, 1, 102, 'Developer', '2023-01-02');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_budget DECIMAL(15, 2);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number_masked VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN department_change_date DATE;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_anniversary DATE;
ALTER TABLE tasks ADD COLUMN status_update_frequency VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN access_level_code INTEGER;
ALTER TABLE departments ADD COLUMN utility_cost_estimate DECIMAL(10, 2);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE tasks ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN time_tracking_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN service_level_agreement VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary_review_date DATE;
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN billing_rate_hourly DECIMAL(10, 2);
ALTER TABLE departments ADD COLUMN internal_code_name VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certifications_list TEXT;
ALTER TABLE tasks ADD COLUMN blocking_issue_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(20)