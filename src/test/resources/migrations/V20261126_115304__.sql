DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    priority INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(20),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Chicago', 2000000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22', 92000);
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority) VALUES (1, 'Infrastructure Setup', 1, '2023-02-01', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority) VALUES (1, 'Database Tuning', 2, '2023-03-01', 2);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
INSERT INTO audit_logs (table_name, operation, performed_by, details, severity_level) VALUES ('employees', 'INSERT', 'admin', 'Added new employee John Doe', 'INFO');
INSERT INTO audit_logs (table_name, operation, performed_by, details, severity_level) VALUES ('projects', 'INSERT', 'admin', 'Created Cloud Migration project', 'HIGH');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 2, 'DBA');
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_name = 'Legacy Cleanup';
DELETE FROM project_tasks WHERE project_id NOT IN (SELECT project_id FROM projects);
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'Austin', 1500000.00, 'MKT01');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('HR', 'San Francisco', 800000.00, 'HR01');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number) VALUES ('Alice', 'Brown', 'alice.brown@company.com', 2, '2022-05-10', 75000, '555-0101');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number) VALUES ('Bob', 'White', 'bob.white@company.com', 2, '2022-06-12', 72000, '555-0102');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status, description, priority_level) VALUES ('Website Redesign', '2023-06-01', '2023-12-01', 2, 'Planned', 'Redesign the corporate site', 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority, estimated_hours, completion_percentage) VALUES (2, 'Design Mockups', 3, '2023-07-01', 1, 40, 10);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority, estimated_hours, completion_percentage) VALUES (2, 'CSS Implementation', 4, '2023-08-01', 2, 80, 0);
UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
DELETE FROM audit_logs WHERE timestamp < CURRENT_DATE - INTERVAL '30 days';
INSERT INTO audit_logs (table_name, operation, performed_by, details, severity_level) VALUES ('departments', 'INSERT', 'admin', 'Created Marketing and HR departments', 'INFO');
UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number) VALUES ('Charlie', 'Green', 'charlie.green@company.com', 3, '2023-01-01', 65000, '555-0201');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number) VALUES ('Diana', 'Black', 'diana.black@company.com', 4, '2023-02-01', 68000, '555-0301');
INSERT INTO audit_logs (table_name, operation, performed_by, details, severity_level) VALUES ('employees', 'INSERT', 'admin', 'Added new staff members', 'INFO');
UPDATE employees SET salary = 95000 WHERE email = 'jane.smith@company.com';
UPDATE departments SET budget = budget + 100000 WHERE name = 'Engineering';
DELETE FROM project_tasks WHERE assigned_to IS NULL;
INSERT INTO project_members (project_id, emp_id, role) VALUES (2, 3, 'Designer');
INSERT INTO project_members (project_id, emp_id, role) VALUES (2, 4, 'Frontend Developer');
UPDATE employees SET phone_number = '555-9999' WHERE first_name = 'John' AND last_name = 'Doe';
UPDATE projects SET status = 'Active' WHERE status = 'Planned';
INSERT INTO audit_logs (table_name, operation, performed_by, details, severity_level) VALUES ('project_tasks', 'UPDATE', 'manager', 'Updated task progress', 'INFO');
INSERT INTO audit_logs (table_name, operation, performed_by, details, severity_level) VALUES ('projects', 'UPDATE', 'manager', 'Set project status to Active', 'INFO');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Finance', 'Chicago', 3000000.00, 'FIN01');
UPDATE employees SET dept_id = 5 WHERE email = 'bob.white@company.com';
UPDATE project_tasks SET completion_percentage = 20 WHERE task_id = 1;
UPDATE project_tasks SET completion_percentage = 5 WHERE task_id = 2;
INSERT INTO audit_logs (table_name, operation, performed_by, details, severity_level) VALUES ('employees', 'UPDATE', 'admin', 'Transferred employee to Finance', 'LOW');
UPDATE departments SET location = 'Dallas' WHERE name = 'Finance';
UPDATE projects SET description = 'Complete re-branding project' WHERE project_name = 'Website Redesign';
INSERT INTO audit_logs (table_name, operation, performed_by, details, severity_level) VALUES ('departments', 'UPDATE', 'admin', 'Changed Finance location to Dallas', 'LOW');
UPDATE projects SET priority_level = 3 WHERE project_name = 'Cloud Migration';
UPDATE employees SET salary = salary + 2000 WHERE hire_date < '2021-01-01';
UPDATE project_tasks SET due_date = due_date + INTERVAL '7 days' WHERE priority = 1;
INSERT INTO audit_logs (table_name, operation, performed_by, details, severity_level) VALUES ('project_tasks', 'UPDATE', 'system', 'Extended due date for priority 1 tasks', 'LOW');
INSERT INTO audit_logs (table_name, operation, performed_by, details, severity_level) VALUES ('projects', 'UPDATE', 'manager', 'Increased priority for Cloud Migration', 'MEDIUM');
UPDATE departments SET budget = budget - 50000 WHERE name = 'HR';
UPDATE employees SET active = FALSE WHERE email = 'charlie.green@company.com';
INSERT INTO audit_logs (table_name, operation, performed_by, details, severity_level) VALUES ('employees', 'UPDATE', 'admin', 'Set Charlie Green to inactive', 'MEDIUM');
UPDATE projects SET status = 'Paused' WHERE project_name = 'Cloud Migration';
INSERT INTO audit_logs (table_name, operation, performed_by, details, severity_level) VALUES ('projects', 'UPDATE', 'admin', 'Paused Cloud Migration project', 'HIGH');
UPDATE project_tasks SET task_name = 'Emergency DB Patch' WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 2;
INSERT INTO audit_logs (table_name, operation, performed_by, details, severity_level) VALUES ('project_tasks', 'UPDATE', 'admin', 'Renamed task and reduced estimated hours', 'MEDIUM')