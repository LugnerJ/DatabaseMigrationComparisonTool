DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_user;

CREATE ROLE manager_role;
CREATE ROLE worker_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    headcount INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE,
    role_type VARCHAR(50),
    status VARCHAR(50),
    performance_score FLOAT,
    office_phone VARCHAR(50),
    is_remote BOOLEAN DEFAULT FALSE,
    years_experience INTEGER,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated INTEGER,
    status VARCHAR(50),
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    client_name VARCHAR(255),
    contract_value INTEGER,
    is_internal BOOLEAN DEFAULT FALSE,
    category VARCHAR(100),
    risk_level VARCHAR(20),
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_emp_id INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_billable BOOLEAN DEFAULT TRUE,
    tags TEXT[],
    created_by VARCHAR(100),
    last_updated_by VARCHAR(100),
    review_status VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO worker_user;

INSERT INTO departments (dept_id, name, location, budget, description) VALUES (1, 'Engineering', 'Building A', 500000.00, 'Core development team');
INSERT INTO departments (dept_id, name, location, budget, description) VALUES (2, 'Marketing', 'Building B', 200000.00, 'Growth and branding');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, 95000, '2022-01-15');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, 105000, '2021-03-10');
INSERT INTO projects (project_id, name, start_date, status, lead_emp_id, dept_id) VALUES (5001, 'Cloud Migration', '2023-05-01', 'In Progress', 102, 1);
INSERT INTO project_tasks (task_id, project_id, assigned_emp_id, title, status) VALUES (9001, 5001, 101, 'Setup DB Cluster', 'Open');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN ssn VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN version VARCHAR(20);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_points INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN work_hours_start TIME;
ALTER TABLE departments ADD COLUMN work_hours_end TIME;
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_tech_stack TEXT;
ALTER TABLE departments ADD COLUMN secondary_tech_stack TEXT;
ALTER TABLE departments ADD COLUMN has_kitchen BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN parking_spaces INTEGER DEFAULT 10;
ALTER TABLE departments ADD COLUMN cleaning_service_day VARCHAR(20);
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN traffic_expected INTEGER;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN license_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN support_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dev_environment_setup VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_test_run_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN is_ui_focused BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_spent_in_minutes INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable_client BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN invoice_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN billing_rate_multiplier FLOAT;