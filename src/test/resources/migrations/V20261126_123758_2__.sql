DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT,
    priority INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name TEXT,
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
GRANT SELECT ON tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (500, 'Data Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (501, 'Cloud Transition', '2023-06-01', '2024-06-01', 'Planning', 2);
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, assigned_to) VALUES (1001, 500, 'Database Schema Setup', 40, 101);
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, assigned_to) VALUES (1002, 500, 'Data Validation', 60, 102);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated) VALUES (1, 500, 101, 'Lead Engineer', 160);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated) VALUES (2, 500, 102, 'Data Architect', 160);

ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by TEXT;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE department_id = 2;
UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 101;
UPDATE projects SET manager_id = 101 WHERE project_id = 500;
UPDATE tasks SET created_by = 'admin' WHERE task_id = 1001;

INSERT INTO departments (department_id, department_name, location, budget, internal_code) VALUES (3, 'HR', 'Building C', 100000.00, 'HR-01');
INSERT INTO departments (department_id, department_name, location, budget, internal_code) VALUES (4, 'Sales', 'Building D', 300000.00, 'SLS-01');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, middle_name) VALUES (103, 'Alice', 'Johnson', 'alice.j@corp.com', 2, '2022-05-10', 75000.00, 'Ann');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, middle_name) VALUES (104, 'Bob', 'Brown', 'bob.b@corp.com', 3, '2019-11-20', 65000.00, 'James');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, manager_id) VALUES (502, 'Corporate Branding', '2023-09-01', '2024-03-01', 'Draft', 3, 103);
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, assigned_to, created_by) VALUES (1003, 501, 'Cloud Assessment', 120, 101, 'manager');
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, assigned_to, created_by) VALUES (1004, 502, 'Logo Design', 200, 103, 'hr_user');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated, is_active) VALUES (3, 501, 101, 'Cloud Consultant', 200, TRUE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated, is_active) VALUES (4, 502, 103, 'Lead Designer', 300, TRUE);

ALTER TABLE employees ALTER COLUMN first_name SET DEFAULT 'Unknown';
ALTER TABLE tasks ALTER COLUMN task_description SET DEFAULT 'No description';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'New';
ALTER TABLE project_assignments ALTER COLUMN role_name SET DEFAULT 'Member';
ALTER TABLE departments ALTER COLUMN department_name SET DEFAULT 'General';

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 500;
UPDATE tasks SET estimated_hours = estimated_hours + 10 WHERE project_id = 501;
UPDATE project_assignments SET is_active = FALSE WHERE assignment_id = 1;

INSERT INTO departments (department_id, department_name, location, budget, internal_code) VALUES (5, 'Operations', 'Building E', 450000.00, 'OPS-01');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, middle_name) VALUES (105, 'Charlie', 'Davis', 'charlie.d@corp.com', 5, '2023-01-05', 80000.00, 'Lee');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, manager_id) VALUES (503, 'Facility Upgrade', '2023-11-01', '2024-11-01', 'Planning', 1, 105);
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, assigned_to, created_by) VALUES (1005, 503, 'Site Survey', 80, 105, 'ops_mgr');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated, is_active) VALUES (5, 503, 105, 'Project Lead', 400, TRUE);

ALTER TABLE projects ADD COLUMN progress INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN deadline DATE;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

UPDATE projects SET progress = 100 WHERE project_id = 500;
UPDATE projects SET progress = 10 WHERE project_id = 501;
UPDATE tasks SET deadline = '2024-01-01' WHERE task_id = 1001;
UPDATE tasks SET deadline = '2024-02-01' WHERE task_id = 1003;
UPDATE employees SET active = TRUE WHERE employee_id = 101;
UPDATE employees SET active = FALSE WHERE employee_id = 102;
UPDATE project_assignments SET start_date = '2023-01-01' WHERE assignment_id = 1;
UPDATE project_assignments SET start_date = '2023-06-01' WHERE assignment_id = 3;