DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS dev_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER,
    notes TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    task_description TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_tasks TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;

GRANT manager_role TO dev_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Chicago', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Austin', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Support', 'Seattle', 200000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_rating) VALUES (101, 'Alice', 'Smith', 'alice@example.com', 1, 95000.00, '2020-01-15', 5);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_rating) VALUES (102, 'Bob', 'Jones', 'bob@example.com', 1, 85000.00, '2021-03-22', 4);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_rating) VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', 2, 75000.00, '2019-11-05', 3);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_rating) VALUES (104, 'Diana', 'Prince', 'diana@example.com', 4, 90000.00, '2022-06-10', 5);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_rating) VALUES (105, 'Evan', 'Wright', 'evan@example.com', 5, 65000.00, '2023-01-20', 4);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, status) VALUES (501, 'Alpha Migration', '2023-01-01', '2023-12-31', 101, 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, status) VALUES (502, 'Beta Launch', '2023-06-01', '2024-06-01', 104, 2, 'Planned');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, status) VALUES (503, 'Gamma Infrastructure', '2023-02-15', '2023-08-15', 102, 3, 'Completed');

INSERT INTO project_tasks (task_id, project_id, task_name, deadline, estimated_hours, task_description) VALUES (1001, 501, 'Setup DB', '2023-02-01 17:00:00', 40, 'Database schema setup');
INSERT INTO project_tasks (task_id, project_id, task_name, deadline, estimated_hours, task_description) VALUES (1002, 501, 'API Design', '2023-03-01 17:00:00', 80, 'REST API specification');
INSERT INTO project_tasks (task_id, project_id, task_name, deadline, estimated_hours, task_description) VALUES (1003, 502, 'Market Analysis', '2023-07-01 17:00:00', 120, 'Research competitor features');
INSERT INTO project_tasks (task_id, project_id, task_name, deadline, estimated_hours, task_description) VALUES (1004, 503, 'Server Patching', '2023-03-15 17:00:00', 20, 'Update kernel and firmware');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date) VALUES (2001, 501, 101, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date) VALUES (2002, 501, 102, 'Backend Developer', '2023-01-05');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date) VALUES (2003, 502, 103, 'Marketing Lead', '2023-06-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date) VALUES (2004, 503, 102, 'DevOps Lead', '2023-02-15');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'Junior';
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN billable_hours INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN vacation_days INTEGER DEFAULT 20;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN roadmap_stage VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000.00;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN role_description SET DEFAULT 'General';
ALTER TABLE employees RENAME COLUMN notes TO personal_summary;
ALTER TABLE projects RENAME COLUMN priority_level TO impact_score;
ALTER TABLE departments RENAME COLUMN budget TO annual_budget;
ALTER TABLE project_tasks RENAME COLUMN task_description TO requirements;
ALTER TABLE project_assignments RENAME COLUMN billable_hours TO billed_hours;