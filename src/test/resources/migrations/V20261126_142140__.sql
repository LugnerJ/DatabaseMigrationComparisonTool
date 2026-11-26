DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    due_date TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (department_id, department_name, budget, location) VALUES (1, 'Engineering', 500000, 'New York');
INSERT INTO departments (department_id, department_name, budget, location) VALUES (2, 'Marketing', 250000, 'San Francisco');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date, job_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 1, 95000, '2020-01-15', 'Lead Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@company.com', 1, 88000, '2021-03-22', 'Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date, job_title) VALUES (3, 'Bob', 'Brown', 'bob.brown@company.com', 2, 72000, '2019-11-05', 'Manager');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 5);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level) VALUES (2, 'Global Branding', '2023-06-01', '2024-06-01', 2, 3);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_employee_id, status, due_date) VALUES (1, 1, 'Setup AWS environment', 1, 'In Progress', '2023-05-01 12:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_employee_id, status, due_date) VALUES (2, 1, 'Database optimization', 2, 'Pending', '2023-06-15 12:00:00');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated) VALUES (1, 1, 1, 'Architect', 120);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated) VALUES (2, 1, 2, 'Developer', 160);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated) VALUES (3, 2, 3, 'Lead', 80);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments RENAME COLUMN location TO office_location;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN priority_level TO urgency_score;
ALTER TABLE project_tasks RENAME COLUMN task_description TO description;
ALTER TABLE project_assignments RENAME COLUMN role_name TO project_role;
INSERT INTO departments (department_id, department_name, budget, office_location, internal_code) VALUES (3, 'Sales', 300000, 'Chicago', 'SL-003');
INSERT INTO employees (employee_id, first_name, last_name, contact_email, department_id, salary, hire_date, job_title, phone_number) VALUES (4, 'Alice', 'White', 'alice.white@company.com', 3, 65000, '2022-02-10', 'Sales Rep', '555-0101');
UPDATE departments SET budget = budget * 1.05 WHERE department_id = 1;
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1 AND job_title = 'Developer';
UPDATE projects SET urgency_score = 10 WHERE urgency_score < 5;
UPDATE project_tasks SET status = 'Completed' WHERE due_date < CURRENT_DATE;
UPDATE project_assignments SET hours_allocated = hours_allocated + 10 WHERE project_id = 1;
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, urgency_score, is_public) VALUES (3, 'Legacy System Decommission', '2024-01-01', '2024-12-31', 1, 8, TRUE);
INSERT INTO project_tasks (task_id, project_id, description, assigned_employee_id, status, due_date, priority) VALUES (3, 3, 'Backup Database', 1, 'Pending', '2024-02-01 09:00:00', 'High');
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 3;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
UPDATE departments SET contact_person = 'Manager 1' WHERE department_id = 1;
UPDATE departments SET contact_person = 'Manager 2' WHERE department_id = 2;
UPDATE departments SET contact_person = 'Manager 3' WHERE department_id = 3;
UPDATE projects SET budget_estimate = 50000 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 20000 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 15000 WHERE project_id = 3;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 10 WHERE task_id = 3;
UPDATE project_assignments SET completion_percentage = 100 WHERE assignment_id = 1;
UPDATE project_assignments SET completion_percentage = 50 WHERE assignment_id = 2;
UPDATE project_assignments SET completion_percentage = 0 WHERE assignment_id = 3;