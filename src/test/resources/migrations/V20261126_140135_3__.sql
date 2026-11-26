DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor_account;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_account WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    description TEXT,
    deadline DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    completion_percentage INTEGER
);

CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(150),
    quantity INTEGER,
    last_audited TIMESTAMP
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    feedback TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date DATE
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON department_resources TO auditor_account;
GRANT SELECT ON employee_performance TO auditor_account;
GRANT SELECT ON project_assignments TO auditor_account;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_allowed BOOLEAN;
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(50);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN technical_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN server_environment VARCHAR(50);

ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN subsidiary_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(5);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN climate_control_id VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN requires_qa BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN deployment_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_by_id INTEGER;

INSERT INTO departments (department_id, department_name, location, budget, manager_id) VALUES (1, 'Engineering', 'Building A', 500000.00, 101);
INSERT INTO departments (department_id, department_name, location, budget, manager_id) VALUES (2, 'Human Resources', 'Building B', 150000.00, 102);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (101, 'John', 'Doe', 'jdoe@company.com', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (102, 'Jane', 'Smith', 'jsmith@company.com', 2);
INSERT INTO projects (project_id, project_name, start_date, budget_allocated) VALUES (500, 'Cloud Migration', '2023-01-01', 75000.00);
INSERT INTO projects (project_id, project_name, start_date, budget_allocated) VALUES (501, 'Database Refactor', '2023-06-01', 45000.00)