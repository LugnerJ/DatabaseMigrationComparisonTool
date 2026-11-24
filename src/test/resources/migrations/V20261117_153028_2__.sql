DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    location_code TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    project_status TEXT DEFAULT 'planned'
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    priority_level INTEGER DEFAULT 1,
    description TEXT,
    completed BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (1, 'Engineering', 'US-NY', 500000.00);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (2, 'Human Resources', 'US-CA', 200000.00);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (3, 'Sales', 'UK-LON', 750000.00);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (4, 'Marketing', 'DE-BER', 300000.00);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (5, 'Operations', 'FR-PAR', 450000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 95000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', '2019-05-22', 85000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@corp.com', '2021-03-10', 70000, 2);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (104, 'Diana', 'Prince', 'diana.prince@corp.com', '2018-11-01', 120000, 3);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (105, 'Edward', 'Norton', 'edward.norton@corp.com', '2022-07-19', 65000, 4);
INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (1, 'Cloud Migration', '2023-01-01', 101);
INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (2, 'HR Automation', '2023-02-15', 103);
INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (3, 'Sales Revamp', '2023-03-20', 104);
INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (4, 'Market Analysis', '2023-04-10', 105);
INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (5, 'Global Logistics', '2023-05-05', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority_level) VALUES (1001, 1, 'Analyze Infrastructure', 101, '2023-02-01', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority_level) VALUES (1002, 1, 'Select Provider', 102, '2023-02-15', 4);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority_level) VALUES (1003, 2, 'Software Selection', 103, '2023-03-01', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority_level) VALUES (1004, 3, 'Data Cleansing', 104, '2023-04-01', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority_level) VALUES (1005, 4, 'Competitor Research', 105, '2023-05-01', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority_level) VALUES (1006, 5, 'Inventory Audit', 101, '2023-06-01', 4);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority_level) VALUES (1007, 1, 'Load Testing', 102, '2023-06-15', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority_level) VALUES (1008, 2, 'Pilot Program', 103, '2023-07-01', 4);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority_level) VALUES (1009, 3, 'Campaign Launch', 104, '2023-07-15', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority_level) VALUES (1010, 4, 'Report Submission', 105, '2023-08-01', 1);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 101, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 102, 'Network Engineer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 103, 'HR Liaison');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (3, 104, 'Sales Strategist');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (4, 105, 'Market Analyst');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (5, 101, 'Ops Coordinator');
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN priority_label TEXT;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_building_id INTEGER;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE departments ADD COLUMN requires_security_clearance BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE employees ADD COLUMN education_level TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;