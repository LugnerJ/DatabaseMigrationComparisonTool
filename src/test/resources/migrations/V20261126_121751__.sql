DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 1, 85000, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 1, 92000, TRUE);
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bbrown@corp.com', '2019-11-05', 2, 60000, TRUE);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects VALUES (2, 'Website Redesign', '2023-06-01', '2023-09-30', 2, 'Planning');

INSERT INTO project_tasks VALUES (5001, 1, 'Setup cloud environment', 101, '2023-02-15', TRUE);
INSERT INTO project_tasks VALUES (5002, 1, 'Data migration testing', 102, '2023-05-20', FALSE);
INSERT INTO project_tasks VALUES (5003, 2, 'Design database schema', 101, '2023-07-01', FALSE);

INSERT INTO project_assignments VALUES (1001, 101, 1, 'Lead Architect', CURRENT_DATE);
INSERT INTO project_assignments VALUES (1002, 102, 1, 'Backend Engineer', CURRENT_DATE);
INSERT INTO project_assignments VALUES (1003, 101, 2, 'Project Manager', CURRENT_DATE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN note TEXT;

SELECT COUNT(*) FROM employees WHERE active = TRUE;
SELECT SUM(salary) FROM employees WHERE dept_id = 1;
SELECT AVG(budget) FROM departments;
SELECT * FROM projects ORDER BY start_date DESC;
SELECT * FROM project_tasks WHERE is_completed = FALSE;
SELECT * FROM project_assignments WHERE hourly_rate > 100.00;
SELECT emp_id, first_name, last_name FROM employees WHERE hire_date > '2020-01-01';
SELECT dept_name, office_location FROM departments WHERE budget > 200000;
SELECT task_description FROM project_tasks WHERE due_date < CURRENT_DATE;
SELECT project_name FROM projects WHERE status = 'In Progress';
SELECT COUNT(*) FROM project_assignments WHERE assignment_date > '2023-01-01';
SELECT AVG(estimated_hours) FROM project_tasks;
SELECT * FROM employees WHERE email LIKE '%@corp.com';
SELECT MAX(salary) FROM employees;
SELECT MIN(hire_date) FROM employees;
SELECT * FROM departments ORDER BY dept_name ASC;
SELECT COUNT(*) FROM projects WHERE priority_level = 1;
SELECT * FROM project_tasks WHERE assigned_to IS NOT NULL;
SELECT project_id, COUNT(*) FROM project_tasks GROUP BY project_id;
SELECT dept_id, SUM(salary) FROM employees GROUP BY dept_id;
SELECT * FROM projects LIMIT 10;
SELECT DISTINCT role_name FROM project_assignments;
SELECT * FROM employees WHERE middle_name IS NULL;
SELECT * FROM projects WHERE client_name IS NULL;
SELECT task_id FROM project_tasks WHERE dependency_task_id IS NOT NULL;
SELECT COUNT(*) FROM employees WHERE active = FALSE;
SELECT * FROM departments WHERE is_active = TRUE;
SELECT SUM(budget_estimate) FROM projects;
SELECT project_name FROM projects WHERE end_date > CURRENT_DATE;
SELECT email FROM employees ORDER BY email;
SELECT COUNT(DISTINCT dept_id) FROM employees;
SELECT * FROM project_assignments WHERE bonus_percentage > 5.00;
SELECT * FROM projects WHERE internal_code LIKE 'A%';
SELECT task_description FROM project_tasks WHERE actual_hours > estimated_hours;
SELECT * FROM employees WHERE tax_id IS NOT NULL;
SELECT COUNT(*) FROM project_tasks WHERE due_date = CURRENT_DATE;
SELECT dept_name FROM departments WHERE floor_number > 2;
SELECT SUM(actual_hours) FROM project_tasks;
SELECT project_id FROM projects WHERE category = 'Software';
SELECT * FROM project_assignments WHERE approval_status = 'Pending';
SELECT AVG(salary) FROM employees WHERE active = TRUE;
SELECT * FROM departments WHERE cost_center_code IS NOT NULL;
SELECT project_name FROM projects WHERE manager_id = 101;
SELECT * FROM project_tasks WHERE completion_notes IS NOT NULL;
SELECT count(*) FROM employees WHERE emergency_contact IS NOT NULL;
SELECT * FROM projects WHERE budget_estimate > 50000;
SELECT * FROM employees WHERE home_address LIKE '%Street%';
SELECT * FROM projects ORDER BY budget_estimate DESC;
SELECT * FROM project_tasks ORDER BY due_date ASC;
SELECT count(*) FROM project_assignments;
SELECT * FROM departments WHERE parent_dept_id IS NULL;
SELECT * FROM projects WHERE status != 'Completed';
SELECT count(*) FROM employees WHERE blood_type IS NOT NULL;
SELECT * FROM project_tasks WHERE assigned_to = 101;
SELECT * FROM departments LIMIT 5;
SELECT * FROM employees OFFSET 1;
SELECT * FROM projects WHERE client_name = 'Acme Corp';
SELECT * FROM project_assignments WHERE assignment_date = CURRENT_DATE;
SELECT sum(bonus_percentage) FROM project_assignments;
SELECT * FROM employees WHERE personal_phone IS NOT NULL;
SELECT * FROM projects WHERE category IS NOT NULL;
SELECT * FROM departments WHERE division_name = 'Operations';
SELECT * FROM project_tasks WHERE dependency_task_id = 5001;
SELECT count(*) FROM projects WHERE end_date < CURRENT_DATE;
SELECT * FROM employees WHERE hire_date < '2020-01-01';
SELECT * FROM project_assignments WHERE approved_by = 102;
SELECT * FROM projects WHERE internal_code = 'P001';
SELECT count(*) FROM project_tasks WHERE is_completed = TRUE;
SELECT * FROM departments WHERE office_location LIKE '%Building%';
SELECT sum(salary) FROM employees;
SELECT * FROM projects WHERE project_name LIKE '%Migration%';
SELECT * FROM project_assignments WHERE note IS NOT NULL;
SELECT * FROM employees WHERE email LIKE 'j%';
SELECT count(*) FROM projects;
SELECT * FROM project_tasks WHERE priority_weight > 5;
SELECT * FROM departments ORDER BY budget DESC;
SELECT * FROM employees WHERE salary > 70000;
SELECT * FROM project_assignments WHERE hourly_rate > 50;
SELECT * FROM projects WHERE start_date > '2023-01-01';
SELECT * FROM project_tasks WHERE actual_hours IS NOT NULL;
SELECT * FROM departments WHERE is_active = FALSE;
SELECT * FROM employees WHERE active = TRUE AND dept_id = 1;
SELECT count(*) FROM project_assignments WHERE hourly_rate < 100;
SELECT * FROM projects WHERE status = 'Planning';
SELECT * FROM project_tasks WHERE due_date IS NOT NULL;
SELECT * FROM departments WHERE division_name IS NOT NULL;
SELECT * FROM employees WHERE middle_name IS NOT NULL;
SELECT * FROM project_assignments WHERE approval_status = 'Approved';
SELECT * FROM projects WHERE manager_id IS NOT NULL;
SELECT * FROM project_tasks WHERE completion_notes LIKE '%Done%';
SELECT * FROM departments WHERE floor_number IS NOT NULL;
SELECT sum(actual_hours) FROM project_tasks WHERE is_completed = TRUE;
SELECT * FROM employees WHERE personal_phone IS NULL;
SELECT * FROM projects WHERE category = 'Infrastructure';
SELECT count(*) FROM project_assignments WHERE note IS NULL;
SELECT * FROM project_tasks WHERE estimated_hours > 40;
SELECT * FROM departments WHERE cost_center_code = 'CC01';
SELECT * FROM employees WHERE tax_id IS NULL;
SELECT * FROM projects WHERE end_date IS NOT NULL;
SELECT * FROM project_assignments WHERE approved_by IS NOT NULL;
SELECT * FROM project_tasks WHERE dependency_task_id IS NULL;
SELECT * FROM departments WHERE parent_dept_id = 1;
SELECT count(*) FROM projects WHERE status = 'In Progress';
SELECT * FROM employees WHERE hire_date = '2020-01-15';
SELECT * FROM project_assignments WHERE bonus_percentage > 0;
SELECT * FROM project_tasks WHERE actual_hours < estimated_hours;
SELECT * FROM projects WHERE budget_estimate < 100000;
SELECT * FROM employees WHERE home_address IS NOT NULL;
SELECT * FROM departments WHERE office_location = 'Building A';
SELECT * FROM project_assignments WHERE assignment_date < CURRENT_DATE;
SELECT count(*) FROM employees WHERE active = TRUE;