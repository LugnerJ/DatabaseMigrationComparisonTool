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
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    hours_allocated NUMERIC(10, 2)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 200000.00, 'Building B', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'HR', 100000.00, 'Building C', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (4, 'Finance', 300000.00, 'Building D', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (5, 'Legal', 150000.00, 'Building E', CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', 1, '2020-01-15', 85000.00, 'Senior Engineer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', 2, '2019-05-22', 72000.00, 'Marketing Lead');
INSERT INTO employees VALUES (103, 'Alice', 'Johnson', 'a.johnson@company.com', 1, '2021-03-10', 90000.00, 'Architect');
INSERT INTO employees VALUES (104, 'Bob', 'Brown', 'b.brown@company.com', 3, '2022-08-01', 65000.00, 'HR Specialist');
INSERT INTO employees VALUES (105, 'Charlie', 'Davis', 'c.davis@company.com', 4, '2023-01-12', 75000.00, 'Accountant');

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-06-01', '2024-06-01', 1, 1);
INSERT INTO projects VALUES (2, 'Brand Refresh', '2023-07-01', '2023-12-01', 2, 2);
INSERT INTO projects VALUES (3, 'Employee Portal', '2023-09-01', '2024-02-01', 1, 3);
INSERT INTO projects VALUES (4, 'Audits', '2023-10-01', '2024-10-01', 4, 1);
INSERT INTO projects VALUES (5, 'Compliance Review', '2023-11-01', '2024-05-01', 5, 2);

INSERT INTO tasks VALUES (1, 1, 'Setup AWS environment', 101, 'In Progress', '2023-12-01');
INSERT INTO tasks VALUES (2, 2, 'Design new logo', 102, 'Completed', '2023-11-15');
INSERT INTO tasks VALUES (3, 3, 'Backend API integration', 103, 'Pending', '2024-01-15');
INSERT INTO tasks VALUES (4, 4, 'Quarterly report', 105, 'In Progress', '2023-12-31');
INSERT INTO tasks VALUES (5, 5, 'Review policy docs', 104, 'Not Started', '2024-02-28');

INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead', 160.00);
INSERT INTO project_assignments VALUES (2, 2, 102, 'Coordinator', 80.00);
INSERT INTO project_assignments VALUES (3, 3, 103, 'Senior Dev', 120.00);
INSERT INTO project_assignments VALUES (4, 4, 105, 'Analyst', 40.00);
INSERT INTO project_assignments VALUES (5, 5, 104, 'Legal Advisor', 20.00);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN note TEXT;