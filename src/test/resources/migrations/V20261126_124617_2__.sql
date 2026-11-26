DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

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
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(50),
    manager_id INTEGER,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    description TEXT,
    budget_allocated INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_category VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    assignment_date DATE,
    hours_per_week INTEGER
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN audit_stamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2023-01-15', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2023-02-20', 2);
INSERT INTO projects (project_id, project_name, status) VALUES (1001, 'Alpha Migration', 'InProgress');
INSERT INTO projects (project_id, project_name, status) VALUES (1002, 'Beta Launch', 'Planned');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to) VALUES (5001, 1001, 'Setup DB', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to) VALUES (5002, 1002, 'Design UI', 102);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned) VALUES (9001, 1001, 101, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned) VALUES (9002, 1002, 102, 'Contributor');

UPDATE projects SET description = 'Main alpha system migration' WHERE project_id = 1001;
UPDATE projects SET description = 'Marketing campaign launch' WHERE project_id = 1002;
UPDATE employees SET salary = 95000 WHERE emp_id = 101;
UPDATE employees SET salary = 85000 WHERE emp_id = 102;
UPDATE departments SET budget = 600000 WHERE dept_id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 5001;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 5002;
UPDATE project_assignments SET hours_per_week = 40 WHERE assignment_id = 9001;
UPDATE project_assignments SET hours_per_week = 20 WHERE assignment_id = 9002;
UPDATE departments SET regional_head = 'Alice Johnson' WHERE dept_id = 1;
UPDATE employees SET job_title = 'Senior Developer' WHERE emp_id = 101;
UPDATE employees SET job_title = 'Marketing Specialist' WHERE emp_id = 102;
UPDATE projects SET priority = 1 WHERE project_id = 1001;
UPDATE projects SET priority = 2 WHERE project_id = 1002;
UPDATE project_tasks SET task_category = 'Backend' WHERE task_id = 5001;
UPDATE project_tasks SET task_category = 'Design' WHERE task_id = 5002;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE projects SET status = 'Completed' WHERE project_id = 1001 AND 1=0;
UPDATE employees SET salary = salary + 5000 WHERE salary < 90000;
UPDATE projects SET budget_allocated = 100000 WHERE project_id = 1001;
UPDATE projects SET budget_allocated = 50000 WHERE project_id = 1002;
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 5001;
UPDATE project_tasks SET complexity_score = 3 WHERE task_id = 5002;
UPDATE employees SET middle_name = 'Middle' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'Jane' WHERE emp_id = 102;
UPDATE departments SET building_number = 10 WHERE dept_id = 1;
UPDATE departments SET building_number = 20 WHERE dept_id = 2;
UPDATE project_assignments SET allocation_percentage = 100 WHERE assignment_id = 9001;
UPDATE project_assignments SET allocation_percentage = 50 WHERE assignment_id = 9002;
UPDATE projects SET access_level = 'Public' WHERE project_id = 1001;
UPDATE projects SET access_level = 'Private' WHERE project_id = 1002;
UPDATE project_tasks SET retry_count = 0 WHERE task_id = 5001;
UPDATE project_tasks SET retry_count = 1 WHERE task_id = 5002;
UPDATE employees SET birth_date = '1990-01-01' WHERE emp_id = 101;
UPDATE employees SET birth_date = '1995-05-05' WHERE emp_id = 102;
UPDATE projects SET client_name = 'Acme Corp' WHERE project_id = 1001;
UPDATE projects SET client_name = 'Globex Inc' WHERE project_id = 1002;