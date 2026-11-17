DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    deadline DATE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE company_assets (
    id SERIAL PRIMARY KEY,
    asset_tag VARCHAR(50),
    type VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO project_manager;

GRANT SELECT ON projects TO junior_dev;
GRANT SELECT ON project_tasks TO junior_dev;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000, '2022-05-10');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('David', 'Wilson', 'david@company.com', 5, 75000, '2019-11-30');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Eve', 'Davis', 'eve@company.com', 3, 65000, '2023-02-14');

INSERT INTO projects (name, deadline, manager_id) VALUES ('Alpha Phase', '2024-12-31', 1);
INSERT INTO projects (name, deadline, manager_id) VALUES ('Beta Launch', '2025-06-30', 2);
INSERT INTO projects (name, deadline, manager_id) VALUES ('Gamma Migration', '2025-01-15', 1);

INSERT INTO project_tasks (project_id, title, description, status, priority) VALUES (1, 'Schema Design', 'Create core tables', 'Done', 1);
INSERT INTO project_tasks (project_id, title, description, status, priority) VALUES (1, 'API Setup', 'Initialize server', 'In Progress', 2);
INSERT INTO project_tasks (project_id, title, description, status, priority) VALUES (2, 'Campaign Launch', 'Start ads', 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, status, priority) VALUES (3, 'Backup', 'Run full backup', 'In Progress', 3);
INSERT INTO project_tasks (project_id, title, description, status, priority) VALUES (3, 'Verification', 'Check integrity', 'Pending', 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Marketing Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 1, 'Architect');

INSERT INTO company_assets (asset_tag, type, assigned_to) VALUES ('LP-001', 'Laptop', 1);
INSERT INTO company_assets (asset_tag, type, assigned_to) VALUES ('LP-002', 'Laptop', 2);
INSERT INTO company_assets (asset_tag, type, assigned_to) VALUES ('MN-001', 'Monitor', 1);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE company_assets ADD COLUMN purchase_date DATE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE projects RENAME COLUMN name TO project_title;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME TO employees;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ADD COLUMN office_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_dept INTEGER;
ALTER TABLE projects ADD COLUMN current_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE company_assets ADD COLUMN last_maintenance DATE;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE project_members ADD COLUMN hours_worked INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN performance_score NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE company_assets ADD COLUMN warranty_expiry DATE;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN comment_log TEXT;
ALTER TABLE company_assets ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_factor VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE company_assets ADD COLUMN cost NUMERIC(12,2);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE departments ADD COLUMN status VARCHAR(20);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE company_assets ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(20);
ALTER TABLE company_assets ADD COLUMN model_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN start_date DATE;
ALTER TABLE company_assets ADD COLUMN storage_location VARCHAR(255);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE company_assets ADD COLUMN status_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE company_assets ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE company_assets ADD COLUMN software_license VARCHAR(255);
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN impact_level VARCHAR(20);
ALTER TABLE company_assets ADD COLUMN mac_address VARCHAR(20)