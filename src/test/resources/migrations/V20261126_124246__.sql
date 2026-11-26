DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_full_time BOOLEAN DEFAULT TRUE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    status VARCHAR(20) DEFAULT 'OPEN',
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    employee_id INTEGER REFERENCES employees(employee_id),
    start_date DATE NOT NULL,
    estimated_hours INTEGER,
    is_billable BOOLEAN DEFAULT TRUE
);

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Sales', 'Building B', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000, 2);
INSERT INTO tasks (task_id, title, description, priority, due_date, status, assigned_to) VALUES (1, 'Database Migration', 'Migrate legacy data to new schema', 1, '2024-12-31', 'IN_PROGRESS', 101);
INSERT INTO tasks (task_id, title, description, priority, due_date, status, assigned_to) VALUES (2, 'Client Meeting', 'Prepare pitch deck', 2, '2024-11-15', 'OPEN', 102);
INSERT INTO project_assignments (assignment_id, project_name, employee_id, start_date, estimated_hours) VALUES (1, 'Cloud Transition', 101, '2024-01-01', 120);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_assignments ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN sponsor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(64);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN risk_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE tasks ADD COLUMN escalation_count INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN platform VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN is_subsidiary BOOLEAN;
ALTER TABLE tasks ADD COLUMN related_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN partner_org VARCHAR(100);
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN iso_country_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_assignments ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN vlan_id INTEGER;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN board_id INTEGER;
ALTER TABLE tasks ADD COLUMN swimlane_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN slack_channel VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE departments ADD COLUMN ip_range VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN vendor_contact VARCHAR(100)