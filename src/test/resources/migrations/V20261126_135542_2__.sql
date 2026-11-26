DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    rank_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    total_budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated NUMERIC(5, 2)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT analyst_role TO app_user;
GRANT manager_role TO app_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 85000.00, '2020-01-15', 1, 3);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 92000.00, '2019-05-20', 1, 4);
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 102, 100000.00, 'in-progress');
INSERT INTO project_tasks VALUES (5001, 1, 'Refactor Database Schema', 101, '2023-06-01', 2);
INSERT INTO project_assignments VALUES (9001, 1, 101, 'Lead Developer', 40.00);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(6, 2);
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN availability_percentage NUMERIC(5, 2);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 30000.00;
ALTER TABLE projects ALTER COLUMN total_budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (103, 'Alice', 'Brown', 'alice.b@corp.com', 70000.00, 3);
INSERT INTO projects (project_id, project_name, start_date, total_budget, status) VALUES (2, 'Office Renovation', '2023-09-01', 50000.00, 'planned');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (5002, 2, 'Furniture selection');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (9002, 2, 103, 'Coordinator');

UPDATE employees SET salary = salary * 1.05 WHERE rank_level > 2;
UPDATE projects SET status = 'completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET priority = 3 WHERE actual_hours > estimated_hours;
UPDATE project_assignments SET availability_percentage = 100 WHERE role_description = 'Lead Developer';

ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN total_budget TO budget_allocation;
ALTER TABLE departments RENAME COLUMN dept_name TO department_name;

COMMENT ON TABLE employees IS 'Contains all staff information';
COMMENT ON COLUMN employees.salary IS 'Annual gross salary in USD';
COMMENT ON TABLE projects IS 'Tracks all ongoing company initiatives';
COMMENT ON TABLE project_tasks IS 'Granular tasks linked to specific projects';

CREATE VIEW active_employee_projects AS SELECT e.first_name, e.last_name, p.project_name FROM employees e JOIN project_assignments pa ON e.emp_id = pa.emp_id JOIN projects p ON pa.project_id = p.project_id WHERE p.status = 'in-progress';