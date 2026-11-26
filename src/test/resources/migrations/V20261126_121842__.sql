DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS staff_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date DATE
);

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments VALUES (2, 'Data Science', 'US-CA');
INSERT INTO departments VALUES (3, 'Human Resources', 'US-TX');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice.smith@example.com', 85000.00, 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob.jones@example.com', 92000.00, 2);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie.brown@example.com', 70000.00, 3);
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana.prince@example.com', 95000.00, 1);
INSERT INTO employees VALUES (105, 'Evan', 'Wright', 'evan.wright@example.com', 88000.00, 2);

INSERT INTO projects VALUES (501, 'Migration Alpha', 500000.00, '2023-01-01', '2023-12-31', 'ACTIVE');
INSERT INTO projects VALUES (502, 'Data Warehouse Build', 750000.00, '2023-03-01', '2024-03-01', 'PLANNING');

INSERT INTO project_tasks VALUES (1001, 501, 'Schema Design', 1, 120);
INSERT INTO project_tasks VALUES (1002, 501, 'ETL Implementation', 2, 200);
INSERT INTO project_tasks VALUES (1003, 502, 'Model Training', 1, 300);

INSERT INTO project_assignments VALUES (1, 501, 101, 'Lead Architect', '2023-01-10');
INSERT INTO project_assignments VALUES (2, 501, 104, 'Database Admin', '2023-01-15');
INSERT INTO project_assignments VALUES (3, 502, 102, 'Data Scientist', '2023-03-10');
INSERT INTO project_assignments VALUES (4, 502, 105, 'Analyst', '2023-03-12');

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON project_assignments TO manager_role;

GRANT analyst_role TO staff_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_notes TEXT;

COMMENT ON TABLE employees IS 'Table storing core employee demographic data';
COMMENT ON TABLE projects IS 'Tracking project lifecycles and budgets';
COMMENT ON TABLE departments IS 'Organizational unit definitions';
COMMENT ON TABLE project_tasks IS 'Task-level tracking for project granular details';
COMMENT ON TABLE project_assignments IS 'Mapping of employees to specific project tasks';

UPDATE employees SET middle_name = 'Ann' WHERE first_name = 'Alice';
UPDATE employees SET middle_name = 'Lee' WHERE first_name = 'Bob';
UPDATE projects SET client_name = 'Global Tech' WHERE project_id = 501;
UPDATE projects SET client_name = 'Data Dynamics' WHERE project_id = 502;
UPDATE project_tasks SET due_date = '2023-06-01' WHERE task_id = 1001;
UPDATE project_tasks SET due_date = '2023-12-01' WHERE task_id = 1002;
UPDATE project_tasks SET due_date = '2024-02-01' WHERE task_id = 1003;
UPDATE departments SET budget_limit = 1000000.00 WHERE department_id = 1;
UPDATE departments SET budget_limit = 2000000.00 WHERE department_id = 2;
UPDATE departments SET budget_limit = 500000.00 WHERE department_id = 3;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_assign_emp ON project_assignments(employee_id);
CREATE INDEX idx_assign_proj ON project_assignments(project_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_dept_name ON departments(department_name);
CREATE INDEX idx_task_priority ON project_tasks(priority_level);
CREATE INDEX idx_projects_name ON projects(project_name);
CREATE INDEX idx_emp_salary ON employees(salary);