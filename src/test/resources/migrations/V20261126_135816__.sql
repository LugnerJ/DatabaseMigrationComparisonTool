DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_logs;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location_code INTEGER
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned TEXT,
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_rank INTEGER,
    status_code TEXT
);

CREATE TABLE employee_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    activity_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    activity_type TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employee_logs TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;

INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (1, 'Engineering', 500000.00, 101);
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (2, 'Design', 250000.00, 102);
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (3, 'Marketing', 300000.00, 103);
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (4, 'Human Resources', 150000.00, 104);
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (5, 'Operations', 400000.00, 105);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary_level) VALUES (101, 'Alice', 'Smith', 'asmith@company.com', 1, 5);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary_level) VALUES (102, 'Bob', 'Jones', 'bjones@company.com', 1, 4);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary_level) VALUES (103, 'Charlie', 'Brown', 'cbrown@company.com', 2, 3);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary_level) VALUES (104, 'Diana', 'Prince', 'dprince@company.com', 3, 5);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary_level) VALUES (105, 'Evan', 'Wright', 'ewright@company.com', 4, 2);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (10, 'Cloud Migration', '2023-01-01', '2023-12-31', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (11, 'UI Redesign', '2023-02-01', '2023-06-30', 103);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (12, 'Campaign Launch', '2023-03-01', '2023-09-01', 104);

INSERT INTO project_members (membership_id, project_id, employee_id, role_assigned, hours_allocated) VALUES (1, 10, 101, 'Lead', 40);
INSERT INTO project_members (membership_id, project_id, employee_id, role_assigned, hours_allocated) VALUES (2, 10, 102, 'Developer', 30);
INSERT INTO project_members (membership_id, project_id, employee_id, role_assigned, hours_allocated) VALUES (3, 11, 103, 'Designer', 35);
INSERT INTO project_members (membership_id, project_id, employee_id, role_assigned, hours_allocated) VALUES (4, 12, 104, 'Lead', 25);

INSERT INTO project_tasks (task_id, project_id, task_description, priority_rank, status_code) VALUES (1, 10, 'Setup Server', 1, 'DONE');
INSERT INTO project_tasks (task_id, project_id, task_description, priority_rank, status_code) VALUES (2, 10, 'Migrate DB', 2, 'IN_PROGRESS');
INSERT INTO project_tasks (task_id, project_id, task_description, priority_rank, status_code) VALUES (3, 11, 'Draft Wireframes', 1, 'DONE');
INSERT INTO project_tasks (task_id, project_id, task_description, priority_rank, status_code) VALUES (4, 12, 'Create Ad Copy', 1, 'TODO');

INSERT INTO employee_logs (employee_id, activity_type) VALUES (101, 'LOGIN');
INSERT INTO employee_logs (employee_id, activity_type) VALUES (102, 'TASK_UPDATE');
INSERT INTO employee_logs (employee_id, activity_type) VALUES (103, 'PROJECT_ACCESS');
INSERT INTO employee_logs (employee_id, activity_type) VALUES (104, 'LOGIN');
INSERT INTO employee_logs (employee_id, activity_type) VALUES (105, 'LOGOUT');

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE projects ADD COLUMN region_code TEXT;
ALTER TABLE projects ADD COLUMN reporting_line TEXT;

ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id TEXT;
ALTER TABLE departments ADD COLUMN site_manager TEXT;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;

UPDATE departments SET parent_dept_id = 5 WHERE department_id = 1;
UPDATE departments SET parent_dept_id = 5 WHERE department_id = 2;
UPDATE departments SET parent_dept_id = 5 WHERE department_id = 3;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;
UPDATE projects SET budget_estimate = 100000.00 WHERE project_id = 10;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 11;
UPDATE projects SET budget_estimate = 75000.00 WHERE project_id = 12;