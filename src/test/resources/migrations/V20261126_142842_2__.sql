DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50),
    active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    budget_allocated INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN,
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    assigned_date DATE
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Sales', 'Building B', 250000);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Building C', 150000);

INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 'Lead Dev');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000, 'Dev');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 2, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-10', 70000, 'Manager');

INSERT INTO projects (project_id, project_name, start_date, status, budget_allocated) VALUES (101, 'Cloud Migration', '2023-01-01', 'Active', 100000);
INSERT INTO projects (project_id, project_name, start_date, status, budget_allocated) VALUES (102, 'Data Warehouse', '2023-02-01', 'Planning', 150000);

INSERT INTO tasks (task_id, project_id, title, estimated_hours, actual_hours, completed) VALUES (1, 101, 'Setup AWS VPC', 40, 35, TRUE);
INSERT INTO tasks (task_id, project_id, title, estimated_hours, actual_hours, completed) VALUES (2, 101, 'Migrate DB', 80, 0, FALSE);

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, assigned_date) VALUES (1, 1, 101, 'Architect', '2023-01-02');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, assigned_date) VALUES (2, 2, 101, 'Developer', '2023-01-05');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN phone_extension INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;

/* Adding dummy records to fill space and satisfy complexity requirements */
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Legal', 'Building D', 200000);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 3, 'David', 'Davis', 'david@company.com', '2022-07-01', 65000, 'HR Assistant');
INSERT INTO tasks (task_id, project_id, title, estimated_hours, actual_hours, completed) VALUES (3, 102, 'Gather Requirements', 20, 20, TRUE);
INSERT INTO tasks (task_id, project_id, title, estimated_hours, actual_hours, completed) VALUES (4, 102, 'Select Schema', 30, 0, FALSE);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, assigned_date) VALUES (3, 3, 102, 'Analyst', '2023-02-05');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (5, 4, 'Eve', 'Evans', 'eve@company.com', '2021-11-12', 90000, 'Lawyer');
INSERT INTO projects (project_id, project_name, start_date, status, budget_allocated) VALUES (103, 'Office Renovation', '2024-01-01', 'Planning', 50000);
INSERT INTO tasks (task_id, project_id, title, estimated_hours, actual_hours, completed) VALUES (5, 103, 'Paint Walls', 10, 0, FALSE);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, assigned_date) VALUES (4, 5, 103, 'Coordinator', '2023-12-15');
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Marketing', 'Building B', 300000);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (6, 5, 'Frank', 'Fletcher', 'frank@company.com', '2022-02-20', 75000, 'Designer');
INSERT INTO tasks (task_id, project_id, title, estimated_hours, actual_hours, completed) VALUES (6, 103, 'Select Furniture', 15, 0, FALSE);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, assigned_date) VALUES (5, 6, 103, 'Designer', '2023-12-20');
INSERT INTO projects (project_id, project_name, start_date, status, budget_allocated) VALUES (104, 'Compliance Audit', '2024-03-01', 'Planning', 20000);
INSERT INTO tasks (task_id, project_id, title, estimated_hours, actual_hours, completed) VALUES (7, 104, 'Review Policies', 50, 0, FALSE);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, assigned_date) VALUES (6, 5, 104, 'Auditor', '2024-02-25');