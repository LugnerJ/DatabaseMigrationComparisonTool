DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    department_code TEXT
);

CREATE TABLE departments (
    department_code TEXT PRIMARY KEY,
    department_name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status TEXT,
    due_date DATE,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    completion_percentage INTEGER
);

INSERT INTO departments (department_code, department_name, location, budget) VALUES ('HR', 'Human Resources', 'Building A', 500000);
INSERT INTO departments (department_code, department_name, location, budget) VALUES ('IT', 'Information Technology', 'Building B', 2000000);
INSERT INTO departments (department_code, department_name, location, budget) VALUES ('FIN', 'Finance', 'Building C', 1000000);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 75000, 'IT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', '2019-05-20', 85000, 'IT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (3, 'Bob', 'Brown', 'bbrown@corp.com', '2021-03-10', 60000, 'HR');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (102, 'Security Audit', '2023-06-01', '2023-09-01', 2);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, due_date, priority, estimated_hours, actual_hours, notes, completion_percentage) VALUES (1, 101, 'Setup Server', 1, 'In Progress', '2023-02-01', 1, 40, 10, 'Initial setup', 25);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, due_date, priority, estimated_hours, actual_hours, notes, completion_percentage) VALUES (2, 101, 'Database Config', 2, 'Pending', '2023-03-01', 2, 80, 0, 'Configuring DB', 0);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, due_date, priority, estimated_hours, actual_hours, notes, completion_percentage) VALUES (3, 102, 'Code Review', 1, 'Completed', '2023-07-01', 3, 20, 20, 'Review done', 100);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, due_date, priority, estimated_hours, actual_hours, notes, completion_percentage) VALUES (4, 102, 'Report Generation', 2, 'Pending', '2023-08-01', 1, 30, 0, 'Analyze logs', 0);

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON projects TO data_analyst;

ALTER TABLE employees ADD COLUMN seniority_level TEXT;
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_id INTEGER;
ALTER TABLE employees ADD COLUMN is_active BOOLEAN;
ALTER TABLE employees ADD COLUMN tax_id TEXT;
ALTER TABLE employees ADD COLUMN bank_account_number TEXT;

UPDATE employees SET seniority_level = 'Senior', remote_worker = TRUE, is_active = TRUE WHERE employee_id = 1;
UPDATE employees SET seniority_level = 'Mid', remote_worker = FALSE, is_active = TRUE WHERE employee_id = 2;
UPDATE employees SET seniority_level = 'Junior', remote_worker = TRUE, is_active = TRUE WHERE employee_id = 3;

ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN vendor_name TEXT;
ALTER TABLE projects ADD COLUMN contract_id TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;

UPDATE projects SET budget_limit = 500000, priority_score = 10, is_confidential = FALSE, category = 'Infrastructure' WHERE project_id = 101;
UPDATE projects SET budget_limit = 100000, priority_score = 8, is_confidential = TRUE, category = 'Security' WHERE project_id = 102;

ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN impact_level TEXT;
ALTER TABLE project_tasks ADD COLUMN is_recurrent BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_tasks ADD COLUMN approval_needed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN approved_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN;

UPDATE project_tasks SET sub_task_count = 5, impact_level = 'High', archived = FALSE WHERE task_id = 1;
UPDATE project_tasks SET sub_task_count = 2, impact_level = 'Medium', archived = FALSE WHERE task_id = 2;
UPDATE project_tasks SET sub_task_count = 0, impact_level = 'Low', archived = TRUE WHERE task_id = 3;
UPDATE project_tasks SET sub_task_count = 10, impact_level = 'High', archived = FALSE WHERE task_id = 4;

ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_internal BOOLEAN;
ALTER TABLE departments ADD COLUMN external_code TEXT;
ALTER TABLE departments ADD COLUMN office_hours TEXT;
ALTER TABLE departments ADD COLUMN building_code TEXT;
ALTER TABLE departments ADD COLUMN parent_department_code TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN created_by_user TEXT;

UPDATE departments SET contact_email = 'hr@corp.com', is_internal = TRUE WHERE department_code = 'HR';
UPDATE departments SET contact_email = 'it@corp.com', is_internal = TRUE WHERE department_code = 'IT';
UPDATE departments SET contact_email = 'fin@corp.com', is_internal = TRUE WHERE department_code = 'FIN';