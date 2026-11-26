DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_allocation DECIMAL(15, 2)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary DECIMAL(12, 2),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(250) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER,
    estimated_hours DECIMAL(5, 1)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (department_id, department_name, location, budget_allocation) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, department_name, location, budget_allocation) VALUES (2, 'Research', 'Boston', 750000.00);
INSERT INTO departments (department_id, department_name, location, budget_allocation) VALUES (3, 'Operations', 'Chicago', 300000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (101, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 95000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (102, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 82000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (103, 'Charlie', 'Davis', 'charlie@example.com', '2019-11-05', 110000.00, 2);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (104, 'Diana', 'Evans', 'diana@example.com', '2022-07-19', 75000.00, 3);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (105, 'Edward', 'Frank', 'edward@example.com', '2023-01-10', 68000.00, 3);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, department_id) VALUES (501, 'Cloud Migration', '2023-06-01', '2024-06-01', 'ACTIVE', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, department_id) VALUES (502, 'AI Research', '2023-09-01', '2025-09-01', 'PLANNING', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, department_id) VALUES (503, 'Infrastructure Audit', '2024-01-01', '2024-03-01', 'COMPLETED', 3);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority_level, estimated_hours) VALUES (1001, 501, 'Setup Database', 101, 1, 40.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority_level, estimated_hours) VALUES (1002, 501, 'API Integration', 102, 2, 80.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority_level, estimated_hours) VALUES (1003, 502, 'Data Cleaning', 103, 1, 120.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority_level, estimated_hours) VALUES (1004, 503, 'Review Logs', 104, 3, 20.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority_level, estimated_hours) VALUES (1005, 503, 'Submit Report', 105, 2, 10.0);

INSERT INTO project_members (member_id, project_id, employee_id, role_description, assignment_date) VALUES (2001, 501, 101, 'Lead', '2023-06-01');
INSERT INTO project_members (member_id, project_id, employee_id, role_description, assignment_date) VALUES (2002, 501, 102, 'Developer', '2023-06-01');
INSERT INTO project_members (member_id, project_id, employee_id, role_description, assignment_date) VALUES (2003, 502, 103, 'Scientist', '2023-09-01');
INSERT INTO project_members (member_id, project_id, employee_id, role_description, assignment_date) VALUES (2004, 503, 104, 'Auditor', '2024-01-01');
INSERT INTO project_members (member_id, project_id, employee_id, role_description, assignment_date) VALUES (2005, 503, 105, 'Support', '2024-01-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_members ADD COLUMN hours_allocated DECIMAL(10, 2);
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;

UPDATE employees SET middle_name = 'X' WHERE employee_id < 200;
UPDATE projects SET priority_score = 10 WHERE project_id = 501;
UPDATE projects SET manager_id = 101 WHERE project_id = 501;
UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'RES-02' WHERE department_id = 2;
UPDATE departments SET internal_code = 'OPS-03' WHERE department_id = 3;
UPDATE project_tasks SET due_date = '2024-07-01' WHERE task_id = 1001;
UPDATE project_tasks SET due_date = '2024-08-01' WHERE task_id = 1002;
UPDATE project_tasks SET due_date = '2024-09-01' WHERE task_id = 1003;
UPDATE project_tasks SET due_date = '2024-03-15' WHERE task_id = 1004;
UPDATE project_tasks SET due_date = '2024-03-20' WHERE task_id = 1005;
UPDATE project_members SET hours_allocated = 100.0 WHERE member_id = 2001;
UPDATE project_members SET hours_allocated = 200.0 WHERE member_id = 2002;
UPDATE project_members SET hours_allocated = 500.0 WHERE member_id = 2003;
UPDATE project_members SET hours_allocated = 40.0 WHERE member_id = 2004;
UPDATE project_members SET hours_allocated = 30.0 WHERE member_id = 2005;

ALTER TABLE employees RENAME TO staff_list;
ALTER TABLE departments RENAME TO company_divisions;
ALTER TABLE projects RENAME TO initiative_boards;
ALTER TABLE project_tasks RENAME TO task_queue;
ALTER TABLE project_members RENAME TO personnel_assignments;