DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location_code CHAR(5),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    deadline DATE,
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name TEXT,
    hours_allocated INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (1, 'Engineering', 500000.00, 'NY001');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (2, 'Design', 200000.00, 'SF002');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (3, 'Marketing', 300000.00, 'CH003');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 1, 88000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', '2019-11-05', 2, 75000);

INSERT INTO projects (project_id, project_name, deadline, lead_employee_id, status, priority) VALUES (5001, 'Cloud Migration', '2024-12-31', 101, 'active', 1);
INSERT INTO projects (project_id, project_name, deadline, lead_employee_id, status, priority) VALUES (5002, 'UX Overhaul', '2024-06-30', 103, 'planned', 2);

INSERT INTO tasks (task_id, project_id, title, description, estimated_hours, assigned_to) VALUES (9001, 5001, 'Database Setup', 'Initialize production cluster', 40, 101);
INSERT INTO tasks (task_id, project_id, title, description, estimated_hours, assigned_to) VALUES (9002, 5001, 'Backup Logic', 'Implement S3 automated backups', 24, 102);
INSERT INTO tasks (task_id, project_id, title, description, estimated_hours, assigned_to) VALUES (9003, 5002, 'Wireframes', 'Create low-fidelity wireframes', 60, 103);

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name, hours_allocated) VALUES (1, 101, 5001, 'Lead Architect', 160);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name, hours_allocated) VALUES (2, 102, 5001, 'Backend Dev', 120);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name, hours_allocated) VALUES (3, 103, 5002, 'Lead Designer', 200);

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN severity_level TEXT;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

UPDATE employees SET middle_name = 'Ann' WHERE employee_id = 101;
UPDATE projects SET progress_percentage = 15 WHERE project_id = 5001;
UPDATE tasks SET severity_level = 'High' WHERE task_id = 9001;
UPDATE departments SET contact_email = 'eng@company.com' WHERE department_id = 1;
UPDATE project_assignments SET start_date = '2024-01-01' WHERE assignment_id = 1;

ALTER TABLE employees ADD COLUMN certification_status TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN division_name TEXT;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

UPDATE employees SET certification_status = 'Certified' WHERE employee_id = 101;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 5001;
UPDATE tasks SET dependency_task_id = 9001 WHERE task_id = 9002;
UPDATE departments SET division_name = 'Technical' WHERE department_id = 1;
UPDATE project_assignments SET end_date = '2024-12-31' WHERE assignment_id = 1;

ALTER TABLE employees ADD COLUMN office_building TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_off_days INTEGER;

UPDATE employees SET office_building = 'Building A' WHERE employee_id = 101;
UPDATE projects SET stakeholder_email = 'ceo@company.com' WHERE project_id = 5001;
UPDATE tasks SET reviewer_id = 102 WHERE task_id = 9001;
UPDATE departments SET floor_number = 4 WHERE department_id = 1;
UPDATE project_assignments SET time_off_days = 2 WHERE assignment_id = 1;

ALTER TABLE employees ADD COLUMN remote_allowed BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_factor TEXT;
ALTER TABLE tasks ADD COLUMN completion_date DATE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN remote_work_ratio NUMERIC(3, 2);

UPDATE employees SET remote_allowed = TRUE WHERE employee_id = 101;
UPDATE projects SET risk_factor = 'Low' WHERE project_id = 5001;
UPDATE tasks SET completion_date = '2024-02-01' WHERE task_id = 9001;
UPDATE departments SET is_active = TRUE WHERE department_id = 1;
UPDATE project_assignments SET remote_work_ratio = 1.00 WHERE assignment_id = 1;