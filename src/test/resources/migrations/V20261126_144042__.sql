DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(20) DEFAULT 'active',
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    manager_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    priority_level SMALLINT DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Chicago', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Sales', 'San Francisco', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Marketing', 'Austin', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Legal', 'Washington', 250000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', 85000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', 60000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (104, 3, 'David', 'Wilson', 'david@company.com', 75000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (105, 4, 'Eve', 'Davis', 'eve@company.com', 70000);

INSERT INTO projects (project_id, project_name, manager_id, priority_level, status) VALUES (1, 'Alpha', 101, 3, 'In Progress');
INSERT INTO projects (project_id, project_name, manager_id, priority_level, status) VALUES (2, 'Beta', 102, 2, 'Planning');
INSERT INTO projects (project_id, project_name, manager_id, priority_level, status) VALUES (3, 'Gamma', 101, 1, 'Completed');

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours) VALUES (1, 1, 101, 'Architecture Design', 40);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours) VALUES (2, 1, 102, 'API Implementation', 80);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours) VALUES (3, 2, 102, 'DB Schema', 20);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (1, 1, 101, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (2, 1, 102, 'Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (3, 2, 102, 'Lead');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE projects ADD COLUMN cost_center INTEGER;
ALTER TABLE projects ADD COLUMN audit_log TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees RENAME COLUMN salary TO base_compensation;

UPDATE employees SET middle_name = 'J' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'K' WHERE emp_id = 102;
UPDATE projects SET cost_center = 100 WHERE project_id = 1;
UPDATE projects SET cost_center = 200 WHERE project_id = 2;
UPDATE departments SET internal_code = 'ENG01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR01' WHERE dept_id = 2;
UPDATE project_tasks SET priority_value = 5 WHERE task_id = 1;
UPDATE project_tasks SET review_status = 'Pending' WHERE task_id = 1;
UPDATE project_assignments SET skill_level = 5 WHERE assignment_id = 1;
UPDATE project_assignments SET hours_allocated = 160 WHERE assignment_id = 1;

-- Finalizing structural verification
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM departments;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_assignments;