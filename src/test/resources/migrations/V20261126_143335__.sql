DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, UPDATE ON tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 200000);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 1, 80000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-05-15', 1, 75000);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (102, 'Brand Overhaul', '2023-03-01', '2023-09-30', 2, 1);

INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, status) VALUES (1001, 101, 'Setup AWS', 2, '2023-02-01', 'In Progress');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, status) VALUES (1002, 101, 'Load Balancer', 2, '2023-03-01', 'Pending');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, status) VALUES (1003, 102, 'Logo Design', 1, '2023-04-01', 'Completed');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated) VALUES (1, 101, 2, 'Lead Developer', 1000);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated) VALUES (2, 102, 1, 'Consultant', 500);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN phase_start DATE;
ALTER TABLE project_assignments ADD COLUMN phase_end DATE;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE employees ADD COLUMN profile_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN seniority_rank VARCHAR(50);
ALTER TABLE departments ADD COLUMN accounting_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_capacity INTEGER;
ALTER TABLE employees ADD COLUMN certifications VARCHAR(1000);
ALTER TABLE departments ADD COLUMN climate_control_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN approval_required BOOLEAN;
ALTER TABLE employees ADD COLUMN team_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);