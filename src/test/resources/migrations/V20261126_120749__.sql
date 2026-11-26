DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    managed_by INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT ON projects TO hr_manager;

GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_lead;
GRANT SELECT ON employees TO project_lead;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Chicago', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Austin', 200000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Operations', 'Seattle', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Bob', 'Johnson', 'bob@company.com', '2019-03-22', 75000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-06-01', 60000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Diana', 'Prince', 'diana@company.com', '2018-11-10', 95000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Edward', 'Norton', 'ed@company.com', '2022-02-14', 55000, 4);

INSERT INTO projects (project_name, start_date, end_date, status, managed_by) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_name, start_date, end_date, status, managed_by) VALUES ('HR Portal Upgrade', '2023-03-01', '2023-09-30', 'Planning', 3);
INSERT INTO projects (project_name, start_date, end_date, status, managed_by) VALUES ('Global Marketing Campaign', '2023-05-01', '2024-05-01', 'Active', 4);

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, due_date) VALUES (1, 'Setup Kubernetes Cluster', 1, 1, '2023-06-01');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, due_date) VALUES (1, 'Database Migration', 2, 2, '2023-07-01');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, due_date) VALUES (2, 'Design New UI', 1, 3, '2023-08-15');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;

UPDATE employees SET phone_number = '555-0101', address = '123 Main St' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak Ave' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103', address = '789 Pine Rd' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104', address = '101 Maple Dr' WHERE emp_id = 4;
UPDATE employees SET phone_number = '555-0105', address = '202 Cedar Ln' WHERE emp_id = 5;

UPDATE projects SET budget_limit = 100000.00, priority_level = 'High' WHERE project_id = 1;
UPDATE projects SET budget_limit = 50000.00, priority_level = 'Medium' WHERE project_id = 2;
UPDATE projects SET budget_limit = 75000.00, priority_level = 'Low' WHERE project_id = 3;

UPDATE project_tasks SET estimated_hours = 40, is_completed = TRUE WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80, is_completed = FALSE WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 20, is_completed = FALSE WHERE task_id = 3;

UPDATE departments SET contact_person = 'Manager A', is_active = TRUE WHERE dept_id = 1;
UPDATE departments SET contact_person = 'Manager B', is_active = TRUE WHERE dept_id = 2;
UPDATE departments SET contact_person = 'Manager C', is_active = TRUE WHERE dept_id = 3;
UPDATE departments SET contact_person = 'Manager D', is_active = TRUE WHERE dept_id = 4;
UPDATE departments SET contact_person = 'Manager E', is_active = TRUE WHERE dept_id = 5;

INSERT INTO project_members (project_id, emp_id, role_name, hours_allocated) VALUES (1, 1, 'Tech Lead', 160);
INSERT INTO project_members (project_id, emp_id, role_name, hours_allocated) VALUES (1, 2, 'Developer', 160);
INSERT INTO project_members (project_id, emp_id, role_name, hours_allocated) VALUES (2, 3, 'HR Specialist', 80);
INSERT INTO project_members (project_id, emp_id, role_name, hours_allocated) VALUES (3, 4, 'Marketing Lead', 120);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET priority = 3 WHERE priority = 1 AND due_date < CURRENT_DATE;

ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE project_tasks RENAME COLUMN task_description TO summary;

UPDATE departments SET dept_name = UPPER(dept_name);
UPDATE employees SET email = LOWER(email);
UPDATE projects SET title = INITCAP(title);

ALTER TABLE employees ADD COLUMN department_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;

UPDATE departments SET cost_center = 1000 WHERE dept_id = 1;
UPDATE departments SET cost_center = 2000 WHERE dept_id = 2;
UPDATE departments SET cost_center = 3000 WHERE dept_id = 3;
UPDATE departments SET cost_center = 4000 WHERE dept_id = 4;
UPDATE departments SET cost_center = 5000 WHERE dept_id = 5;

UPDATE projects SET client_name = 'Alpha Corp' WHERE project_id = 1;
UPDATE projects SET client_name = 'Beta Inc' WHERE project_id = 2;
UPDATE projects SET client_name = 'Gamma Ltd' WHERE project_id = 3;

ALTER TABLE project_tasks DROP COLUMN notes;
ALTER TABLE projects DROP COLUMN client_name;
ALTER TABLE employees DROP COLUMN department_code;
ALTER TABLE departments DROP COLUMN cost_center;

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);

UPDATE employees SET emergency_contact = 'None';
UPDATE departments SET region = 'North America';
UPDATE projects SET category = 'General';
UPDATE project_tasks SET severity = 'Low';

ALTER TABLE employees RENAME COLUMN emergency_contact TO next_of_kin;
ALTER TABLE projects RENAME COLUMN category TO project_type;
ALTER TABLE departments RENAME COLUMN region TO operational_zone;
ALTER TABLE project_tasks RENAME COLUMN severity TO impact_level;

DELETE FROM project_members WHERE hours_allocated = 0;
DELETE FROM project_tasks WHERE assigned_to IS NULL;
DELETE FROM projects WHERE status = 'Archived';