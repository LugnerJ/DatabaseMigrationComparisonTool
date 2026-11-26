DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level SMALLINT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    completed_hours INTEGER,
    status_code VARCHAR(20),
    deadline_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 78000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 65000);
INSERT INTO projects (project_id, project_name, start_date, department_id, priority_level) VALUES (501, 'Cloud Migration', '2023-01-01', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, department_id, priority_level) VALUES (502, 'Brand Campaign', '2023-02-15', 2, 2);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, completed_hours, status_code) VALUES (9001, 501, 'Server Setup', 40, 40, 'DONE');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, completed_hours, status_code) VALUES (9002, 501, 'Database Migration', 120, 80, 'IN_PROGRESS');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, completed_hours, status_code) VALUES (9003, 502, 'Market Research', 60, 60, 'DONE');
INSERT INTO project_members (project_id, employee_id, role_description, assigned_date) VALUES (501, 101, 'Lead Architect', '2023-01-02');
INSERT INTO project_members (project_id, employee_id, role_description, assigned_date) VALUES (501, 102, 'Backend Developer', '2023-01-02');
INSERT INTO project_members (project_id, employee_id, role_description, assigned_date) VALUES (502, 103, 'Marketing Lead', '2023-02-16');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;

UPDATE employees SET middle_name = 'Ann' WHERE employee_id = 101;
UPDATE employees SET middle_name = 'Lee' WHERE employee_id = 102;
UPDATE employees SET middle_name = 'Ray' WHERE employee_id = 103;
UPDATE employees SET emergency_contact = 'John Doe' WHERE employee_id = 101;
UPDATE employees SET emergency_contact = 'Jane Doe' WHERE employee_id = 102;
UPDATE employees SET emergency_contact = 'Sue Doe' WHERE employee_id = 103;
UPDATE projects SET is_confidential = TRUE WHERE project_id = 501;
UPDATE project_tasks SET priority_label = 'URGENT' WHERE task_id = 9002;
UPDATE project_tasks SET priority_label = 'NORMAL' WHERE task_id = 9001;
UPDATE project_tasks SET priority_label = 'LOW' WHERE task_id = 9003;
UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE department_id = 2;

SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT avg(salary) FROM employees;
SELECT sum(budget_allocation) FROM departments;
SELECT * FROM projects WHERE priority_level < 3;
SELECT * FROM project_tasks WHERE status_code = 'DONE';
SELECT * FROM employees WHERE hire_date > '2020-01-01';
SELECT * FROM employees LEFT JOIN departments ON employees.department_id = departments.department_id;
SELECT * FROM project_tasks JOIN projects ON project_tasks.project_id = projects.project_id;
SELECT * FROM project_members JOIN employees ON project_members.employee_id = employees.employee_id;
SELECT employee_id, sum(completed_hours) FROM project_tasks JOIN project_members ON project_tasks.project_id = project_members.project_id GROUP BY employee_id;
SELECT project_id, count(member_id) FROM project_members GROUP BY project_id HAVING count(member_id) > 1;
SELECT * FROM departments ORDER BY budget_allocation DESC;
SELECT * FROM employees ORDER BY last_name ASC;
SELECT * FROM projects ORDER BY start_date;
SELECT DISTINCT role_description FROM project_members;
SELECT * FROM employees WHERE email LIKE '%@company.com';
SELECT * FROM projects WHERE project_name ILIKE '%cloud%';
SELECT * FROM project_tasks WHERE estimated_hours > completed_hours;
SELECT * FROM employees WHERE is_active = TRUE;
SELECT * FROM departments WHERE office_location IS NOT NULL;
SELECT * FROM project_members WHERE assigned_date BETWEEN '2023-01-01' AND '2023-12-31';
SELECT * FROM projects WHERE start_date IS NULL;
SELECT * FROM employees LIMIT 10 OFFSET 0;
SELECT * FROM project_tasks LIMIT 5;
SELECT * FROM departments LIMIT 2;
SELECT * FROM project_members LIMIT 3;
SELECT * FROM employees WHERE department_id IN (1, 2);