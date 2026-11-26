DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50),
    notes TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    hours_estimated INTEGER,
    feedback_notes TEXT,
    revision_count INTEGER DEFAULT 0
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    hours_per_week INTEGER,
    effective_date DATE,
    active_status BOOLEAN DEFAULT TRUE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (department_id, department_name, budget, location) VALUES (1, 'Engineering', 500000, 'Building A');
INSERT INTO departments (department_id, department_name, budget, location) VALUES (2, 'Marketing', 200000, 'Building B');
INSERT INTO departments (department_id, department_name, budget, location) VALUES (3, 'HR', 100000, 'Building C');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (101, 'John', 'Doe', 'jdoe@example.com', 1, '2020-01-15', 80000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', 1, '2021-03-22', 85000, 'Active');

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level, budget_allocated, manager_id) VALUES (501, 'Cloud Migration', '2023-06-01', '2024-06-01', 1, 1, 50000, 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level, budget_allocated, manager_id) VALUES (502, 'Brand Refresh', '2023-09-01', '2023-12-31', 2, 2, 20000, 102);

INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, complexity_score, hours_estimated) VALUES (1001, 501, 'Setup AWS environment', 101, '2023-07-01', TRUE, 8, 40);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, complexity_score, hours_estimated) VALUES (1002, 501, 'Data migration testing', 102, '2023-08-01', FALSE, 7, 60);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_assigned, hours_per_week, effective_date) VALUES (1, 501, 101, 'Lead Architect', 40, '2023-06-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_assigned, hours_per_week, effective_date) VALUES (2, 501, 102, 'System Analyst', 30, '2023-06-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN category_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN department_code CHAR(5);
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(20);

UPDATE employees SET salary = salary * 1.05 WHERE status = 'Active';
UPDATE projects SET budget_allocated = budget_allocated + 5000 WHERE priority_level = 1;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1001;
UPDATE project_assignments SET hours_per_week = 35 WHERE assignment_id = 2;
UPDATE departments SET budget = budget * 1.10 WHERE department_id = 1;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE tasks SET severity_level = 'High' WHERE task_id = 1002;
UPDATE projects SET compliance_flag = TRUE WHERE project_name LIKE 'Cloud%';
UPDATE departments SET department_code = 'ENG01' WHERE department_id = 1;
UPDATE departments SET department_code = 'MKT01' WHERE department_id = 2;
UPDATE departments SET department_code = 'HR001' WHERE department_id = 3;
UPDATE project_assignments SET skill_required = 'AWS' WHERE assignment_id = 1;
UPDATE project_assignments SET skill_required = 'SQL' WHERE assignment_id = 2;
UPDATE project_assignments SET resource_type = 'FullTime' WHERE assignment_id = 1;
UPDATE project_assignments SET resource_type = 'Contractor' WHERE assignment_id = 2;
UPDATE employees SET emergency_contact = 'John Doe Sr.' WHERE employee_id = 101;
UPDATE employees SET emergency_contact = 'Mary Smith' WHERE employee_id = 102;
UPDATE projects SET is_internal = FALSE WHERE project_name = 'Brand Refresh';
UPDATE tasks SET category_code = 'IT' WHERE project_id = 501;
UPDATE tasks SET category_code = 'MKT' WHERE project_id = 502;
UPDATE employees SET notes = 'Senior developer assigned to cloud initiatives' WHERE employee_id = 101;
UPDATE employees SET notes = 'Junior developer focusing on data integrity' WHERE employee_id = 102;