DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title TEXT,
    performance_rating SMALLINT,
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    status TEXT,
    priority SMALLINT
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name TEXT,
    target_date DATE,
    is_completed BOOLEAN
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name TEXT,
    start_date DATE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Sales', 'Building B', 250000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (3, 'HR', 'Building C', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 75000, 1, 'Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-10', 95000, 2, 'Sales Lead');

INSERT INTO projects (project_id, project_name, description, start_date, end_date, budget, status, priority) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers', '2023-01-01', '2023-12-31', 100000, 'In Progress', 1);
INSERT INTO projects (project_id, project_name, description, start_date, end_date, budget, status, priority) VALUES (2, 'New Website', 'Launch e-commerce site', '2023-06-01', '2023-11-30', 50000, 'Planning', 2);

INSERT INTO project_milestones (milestone_id, project_id, milestone_name, target_date, is_completed) VALUES (1, 1, 'Requirement Analysis', '2023-02-01', TRUE);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, target_date, is_completed) VALUES (2, 1, 'System Design', '2023-04-01', FALSE);

INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, assigned_employee_id, due_date) VALUES (1, 1, 'Configure AWS VPC', 40, 101, '2023-03-15');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, assigned_employee_id, due_date) VALUES (2, 1, 'Setup DB Cluster', 80, 102, '2023-05-20');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, start_date) VALUES (1, 1, 101, 'Lead', '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, start_date) VALUES (2, 1, 102, 'Member', '2023-01-01');

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE departments ADD COLUMN regional_code TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN status_update TEXT;
ALTER TABLE project_milestones ADD COLUMN weight INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;

UPDATE projects SET internal_code = 'PRJ-001' WHERE project_id = 1;
UPDATE projects SET internal_code = 'PRJ-002' WHERE project_id = 2;
UPDATE employees SET middle_name = 'Ann' WHERE employee_id = 101;
UPDATE employees SET middle_name = 'Lee' WHERE employee_id = 102;
UPDATE employees SET middle_name = 'Jay' WHERE employee_id = 103;

ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET NOT NULL;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;