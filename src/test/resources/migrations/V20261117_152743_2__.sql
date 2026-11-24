DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (department_id, name, location, budget, is_active) VALUES (1, 'Engineering', 'Building A', 1000000, TRUE);
INSERT INTO departments (department_id, name, location, budget, is_active) VALUES (2, 'HR', 'Building B', 500000, TRUE);
INSERT INTO departments (department_id, name, location, budget, is_active) VALUES (3, 'Marketing', 'Building C', 750000, TRUE);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 90000, 'Lead Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 85000, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (103, 'Alice', 'Johnson', 'alice.johnson@corp.com', 2, '2019-07-10', 70000, 'HR Manager');

INSERT INTO projects (project_id, name, description, start_date, end_date, status, department_id) VALUES (501, 'Apollo', 'System Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (project_id, name, description, start_date, end_date, status, department_id) VALUES (502, 'Zephyr', 'Cloud Setup', '2023-02-01', '2023-06-30', 'Completed', 1);

INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1001, 501, 101, 'Project Lead');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1002, 501, 102, 'Backend Developer');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1003, 502, 102, 'DevOps Engineer');

INSERT INTO project_tasks (task_id, project_id, title, description, priority, due_date, assigned_to, is_completed) VALUES (9001, 501, 'DB Schema Design', 'Draft initial structure', 1, '2023-02-01', 101, TRUE);
INSERT INTO project_tasks (task_id, project_id, title, description, priority, due_date, assigned_to, is_completed) VALUES (9002, 501, 'API Integration', 'Connect internal services', 2, '2023-03-01', 102, FALSE);
INSERT INTO project_tasks (task_id, project_id, title, description, priority, due_date, assigned_to, is_completed) VALUES (9003, 502, 'Network Config', 'VPC and Subnet', 1, '2023-02-15', 102, TRUE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE employees ALTER COLUMN salary TYPE INTEGER;
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN primary_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN language_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_members ADD COLUMN assignment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(50);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE project_members ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE employees ADD COLUMN work_permits TEXT;
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_members ADD COLUMN comments TEXT;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN hq_id INTEGER;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE departments ADD COLUMN org_chart_link TEXT;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN training_completed BOOLEAN;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE employees ADD COLUMN vehicle_plate VARCHAR(20);
ALTER TABLE departments ADD COLUMN service_level_agreement TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN;
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_hours TEXT;
ALTER TABLE projects ADD COLUMN client_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN authorization_level INTEGER;
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE projects ADD COLUMN maintenance_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN retirement_date DATE;
ALTER TABLE departments ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN biometric_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;