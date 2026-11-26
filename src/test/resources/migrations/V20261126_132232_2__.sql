DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    established_date DATE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(20),
    priority INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(150) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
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
GRANT SELECT, UPDATE(actual_hours, notes) ON tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, '2020-01-01');
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, '2020-05-15');
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, '2021-02-10');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-02-01', 1, 95000, 'Lead Engineer', TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob@company.com', '2020-06-20', 1, 80000, 'Software Engineer', TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', '2021-03-05', 2, 75000, 'Marketing Specialist', TRUE);

INSERT INTO projects VALUES (1001, 'System Migration', '2023-01-01', '2023-12-31', 101, 'Active', 1, 'Migrating core systems');
INSERT INTO projects VALUES (1002, 'Brand Refresh', '2023-04-01', '2023-09-30', 103, 'Active', 2, 'Updating company identity');

INSERT INTO tasks VALUES (1, 1001, 'Database Schema Setup', 101, '2023-02-01', 40, 35, 'High', 'Done');
INSERT INTO tasks VALUES (2, 1001, 'API Integration', 102, '2023-03-15', 80, 0, 'High', 'Pending');
INSERT INTO tasks VALUES (3, 1002, 'Design Concepts', 103, '2023-05-01', 120, 100, 'Medium', 'Review needed');

INSERT INTO project_assignments VALUES (1, 1001, 101, 'Manager', 100, '2023-01-01', '2023-12-31');
INSERT INTO project_assignments VALUES (2, 1001, 102, 'Developer', 100, '2023-01-01', '2023-12-31');
INSERT INTO project_assignments VALUES (3, 1002, 103, 'Designer', 100, '2023-04-01', '2023-09-30');

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 'Medium';
ALTER TABLE tasks ALTER COLUMN actual_hours SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 100;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Office';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Planning';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE tasks ADD COLUMN created_at DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ADD COLUMN is_primary_role BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN vacation_days INTEGER DEFAULT 20;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);