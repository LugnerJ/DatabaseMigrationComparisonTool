DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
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
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    priority INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_level) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 5);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_level) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 4);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_level) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 3);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (500, 'Cloud Migration', '2023-06-01', '2024-06-01', 101, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (501, 'Mobile App', '2023-09-01', '2024-09-01', 102, 'Planning');

INSERT INTO project_members (assignment_id, project_id, emp_id, role) VALUES (1, 500, 101, 'Lead Architect');
INSERT INTO project_members (assignment_id, project_id, emp_id, role) VALUES (2, 500, 102, 'Developer');
INSERT INTO project_members (assignment_id, project_id, emp_id, role) VALUES (3, 501, 103, 'Designer');

INSERT INTO project_tasks (task_id, project_id, title, description, priority, due_date) VALUES (1001, 500, 'Define Arch', 'Draft initial architecture diagrams', 1, '2023-07-01');
INSERT INTO project_tasks (task_id, project_id, title, description, priority, due_date) VALUES (1002, 500, 'Setup Dev Env', 'Provision staging servers', 1, '2023-07-15');
INSERT INTO project_tasks (task_id, project_id, title, description, priority, due_date) VALUES (1003, 501, 'User Research', 'Interview key stakeholders', 2, '2023-10-01');
INSERT INTO project_tasks (task_id, project_id, title, description, priority, due_date) VALUES (1004, 501, 'Wireframes', 'Create low fidelity mockups', 2, '2023-10-15');
INSERT INTO project_tasks (task_id, project_id, title, description, priority, due_date) VALUES (1005, 501, 'Final Review', 'Present designs to board', 3, '2023-11-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE projects ALTER COLUMN priority_score SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;

INSERT INTO departments (dept_id, dept_name, office_location, budget, internal_code) VALUES (4, 'Finance', 'Building D', 300000.00, 'FIN-01');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_level, phone_number) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4, '2022-01-01', 6, '555-1234');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority_score) VALUES (502, 'Budget Audit', '2024-01-01', '2024-02-01', 104, 'New', 10);
INSERT INTO project_members (assignment_id, project_id, emp_id, role) VALUES (4, 502, 104, 'Auditor');
INSERT INTO project_tasks (task_id, project_id, title, description, priority, due_date, estimated_hours) VALUES (1006, 502, 'Prepare Docs', 'Gather financial reports', 1, '2024-01-15', 40);

UPDATE employees SET salary_level = salary_level + 1 WHERE dept_id = 1;
UPDATE projects SET status = 'In Progress' WHERE status = 'Active';
UPDATE project_tasks SET estimated_hours = 80 WHERE priority = 1 AND estimated_hours = 0;
UPDATE departments SET budget = budget * 1.05 WHERE dept_name = 'Engineering';

-- Final verification dummy ops
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM project_tasks;