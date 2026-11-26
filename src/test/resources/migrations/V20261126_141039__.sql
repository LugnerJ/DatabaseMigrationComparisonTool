DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@example.com', 1, '2022-01-15', 85000, 'active');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 1, '2023-03-22', 92000, 'active');
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'alice.brown@example.com', 2, '2021-11-05', 75000, 'active');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 101);
INSERT INTO projects VALUES (2, 'New Website', '2024-02-01', '2024-06-30', 102);
INSERT INTO project_tasks VALUES (1001, 1, 'Analyze Infrastructure', 1, 40);
INSERT INTO project_tasks VALUES (1002, 1, 'Deploy Server', 2, 80);
INSERT INTO project_tasks VALUES (1003, 2, 'Design Homepage', 1, 20);
INSERT INTO project_assignments VALUES (1, 101, 1001, 'Lead', '2024-01-02');
INSERT INTO project_assignments VALUES (2, 102, 1002, 'Developer', '2024-01-05');
INSERT INTO project_assignments VALUES (3, 103, 1003, 'Designer', '2024-02-05');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_description SET NOT NULL;

INSERT INTO departments (dept_id, dept_name, location, budget, created_at, manager_name) VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP, 'Sarah Connor');
INSERT INTO departments (dept_id, dept_name, location, budget, created_at, manager_name) VALUES (4, 'Finance', 'Building D', 150000.00, CURRENT_TIMESTAMP, 'Michael Scott');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status, phone_number, office_number) VALUES (104, 'Bob', 'White', 'bob.white@example.com', 3, '2023-05-10', 60000, 'active', '555-0101', 301);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status, phone_number, office_number) VALUES (105, 'Charlie', 'Green', 'charlie.green@example.com', 4, '2023-06-15', 70000, 'active', '555-0102', 401);
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_emp_id, priority_level) VALUES (3, 'Payroll Update', '2024-03-01', '2024-08-30', 105, 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_emp_id, priority_level) VALUES (4, 'Employee Engagement', '2024-04-01', '2024-09-30', 104, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, due_date, assignee_id) VALUES (1004, 3, 'Update Tax Rates', 1, 30, '2024-05-01', 105);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, due_date, assignee_id) VALUES (1005, 4, 'Plan Outing', 2, 15, '2024-06-01', 104);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description, assigned_date, efficiency_rating) VALUES (4, 105, 1004, 'Finance Lead', '2024-03-05', 9);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description, assigned_date, efficiency_rating) VALUES (5, 104, 1005, 'Organizer', '2024-04-05', 8);

ALTER TABLE employees RENAME TO staff;
ALTER TABLE staff RENAME COLUMN first_name TO given_name;
ALTER TABLE staff RENAME COLUMN last_name TO surname;
ALTER TABLE projects RENAME TO initiatives;
ALTER TABLE initiatives RENAME COLUMN project_name TO initiative_name;
ALTER TABLE departments RENAME TO divisions;
ALTER TABLE project_tasks RENAME TO tasks;
ALTER TABLE project_assignments RENAME TO assignments;

GRANT SELECT ON staff TO manager_role;
GRANT SELECT ON initiatives TO manager_role;
GRANT SELECT ON divisions TO manager_role;
GRANT SELECT ON tasks TO manager_role;
GRANT SELECT ON assignments TO manager_role;