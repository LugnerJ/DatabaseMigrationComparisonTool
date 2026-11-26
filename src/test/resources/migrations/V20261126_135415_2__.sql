DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100),
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE department_staff (
    department_id INTEGER REFERENCES departments(department_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(100),
    PRIMARY KEY (department_id, employee_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(150),
    target_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated INTEGER
);

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_staff TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;

GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON department_staff TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_milestones TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2020-02-15', 80000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2021-03-10', 65000.00);
INSERT INTO departments (department_id, department_name, budget, location) VALUES (10, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (department_id, department_name, budget, location) VALUES (20, 'Sales', 300000.00, 'Building B');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (100, 'Migration Phase 1', '2023-01-01', '2023-12-31', 'IN_PROGRESS');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (101, 'Reporting Tool', '2023-06-01', '2024-06-01', 'PLANNED');

INSERT INTO project_tasks (task_id, project_id, task_name, priority, description) VALUES (1001, 100, 'Database Setup', 1, 'Initial schema setup');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, description) VALUES (1002, 100, 'Data Migration', 2, 'Copying legacy records');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, description) VALUES (2001, 101, 'Design UI', 1, 'Mockups for reporting');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN department_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN security_clearance INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(250);
ALTER TABLE departments ALTER COLUMN department_name SET DATA TYPE VARCHAR(150);
ALTER TABLE project_milestones ALTER COLUMN milestone_name SET DATA TYPE VARCHAR(200);
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN status TO project_state;
ALTER TABLE project_tasks RENAME COLUMN priority TO task_priority;
ALTER TABLE departments RENAME COLUMN location TO office_building;
ALTER TABLE project_milestones RENAME COLUMN target_date TO deadline;
ALTER TABLE project_assignments RENAME COLUMN hours_allocated TO weekly_hours;