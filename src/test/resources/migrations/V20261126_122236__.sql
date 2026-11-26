DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assignment VARCHAR(50),
    join_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    deadline TIMESTAMP,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'HR', 150000.00, 'Building B', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Sales', 300000.00, 'Building C', CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000.00, 'Active');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 92000.00, 'Active');
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bbrown@corp.com', 2, '2019-11-02', 70000.00, 'Active');

INSERT INTO projects VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 102, 100000.00);
INSERT INTO projects VALUES (1002, 'Internal Portal', '2023-06-01', '2024-06-01', 101, 50000.00);

INSERT INTO project_members (project_id, emp_id, role_assignment, join_date) VALUES (1001, 101, 'Lead', '2023-01-01');
INSERT INTO project_members (project_id, emp_id, role_assignment, join_date) VALUES (1001, 102, 'Architect', '2023-01-01');

INSERT INTO project_tasks VALUES (1, 1001, 101, 'Setup environment', '2023-02-01 17:00:00', 1, TRUE);
INSERT INTO project_tasks VALUES (2, 1001, 102, 'Design database', '2023-03-01 17:00:00', 1, FALSE);
INSERT INTO project_tasks VALUES (3, 1002, 101, 'Gather requirements', '2023-07-01 17:00:00', 2, FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE projects SET priority_level = 1 WHERE project_id = 1001;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_members SET notes = 'Primary contact' WHERE emp_id = 101;
UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE emp_id = 101;
UPDATE departments SET floor_number = 3 WHERE dept_id = 1;
UPDATE projects SET sponsor_name = 'Tech Corp' WHERE project_id = 1001;
UPDATE project_tasks SET blocker_task_id = 1 WHERE task_id = 2;
UPDATE employees SET emergency_contact = 'Jane Doe' WHERE emp_id = 101;

INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (4, 'Support', 100000.00, 'Building D');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (104, 'Alice', 'White', 'awhite@corp.com', 4);
INSERT INTO projects (project_id, project_name, manager_id) VALUES (1003, 'Legacy Support', 104);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description) VALUES (4, 1003, 104, 'Fix bugs');
INSERT INTO project_members (project_id, emp_id, role_assignment) VALUES (1003, 104, 'Manager');

-- Complex query verification
SELECT e.first_name, e.last_name, d.dept_name, p.project_name
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN project_members pm ON e.emp_id = pm.emp_id
JOIN projects p ON pm.project_id = p.project_id
WHERE e.salary > 50000 AND d.is_active = TRUE;

-- Additional administrative cleanups
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM developer_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO developer_role;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0;
ALTER TABLE project_members ALTER COLUMN join_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN dept_id SET DEFAULT 1;