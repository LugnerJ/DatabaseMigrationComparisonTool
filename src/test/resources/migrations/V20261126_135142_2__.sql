DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER,
    priority_level INTEGER
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    hours_allocated INTEGER,
    start_date DATE
);
CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    user_name VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Human Resources', 'Building C', 150000.00);
INSERT INTO projects (project_id, title, start_date, status, department_id, priority_level) VALUES (101, 'Cloud Migration', '2023-01-01', 'Active', 1, 1);
INSERT INTO projects (project_id, title, start_date, status, department_id, priority_level) VALUES (102, 'Brand Refresh', '2023-03-01', 'Planning', 2, 2);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (1001, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (1002, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-02-20', 92000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (1003, 'Alice', 'Brown', 'abrown@corp.com', 2, '2019-11-10', 78000);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (1, 1001, 101, 'Lead Developer', 40);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (2, 1002, 101, 'System Architect', 40);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (3, 1003, 102, 'Creative Director', 30);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (1, 'departments', 'INSERT', 'admin', 'Created Engineering department');
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (2, 'employees', 'INSERT', 'admin', 'Added new developer John Doe');
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (3, 'projects', 'INSERT', 'admin', 'Created Cloud Migration project');
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (4, 'employees', 'UPDATE', 'admin', 'Updated phone number for John Doe');
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (5, 'departments', 'UPDATE', 'admin', 'Set manager for Marketing');
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (6, 'projects', 'UPDATE', 'admin', 'Updated project status');
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (7, 'project_assignments', 'INSERT', 'admin', 'Assigned John Doe to project');
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (8, 'employees', 'UPDATE', 'admin', 'Salary adjustment');
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (9, 'projects', 'UPDATE', 'admin', 'Prioritization update');
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (10, 'employees', 'INSERT', 'admin', 'Added new Marketing lead');
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE status = 'Active' AND start_date < '2023-02-01';
UPDATE departments SET budget = budget * 1.1 WHERE name = 'Engineering';
DELETE FROM project_assignments WHERE hours_allocated = 0;
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (11, 'employees', 'UPDATE', 'admin', 'Mass salary increase for Engineering');
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (12, 'projects', 'UPDATE', 'admin', 'Batch status change');
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (13, 'departments', 'UPDATE', 'admin', 'Budget growth');
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (14, 'project_assignments', 'DELETE', 'admin', 'Cleaned up zero hours');
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (15, 'employees', 'UPDATE', 'admin', 'Performance review updates');
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (16, 'employees', 'UPDATE', 'admin', 'Department transfer process');
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (17, 'projects', 'INSERT', 'admin', 'New Q4 initiative');
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (18, 'departments', 'UPDATE', 'admin', 'Reorganization of offices');
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (19, 'employees', 'UPDATE', 'admin', 'Termination process');
INSERT INTO audit_logs (log_id, table_name, action_type, user_name, description) VALUES (20, 'employees', 'UPDATE', 'admin', 'Role promotion');
UPDATE employees SET email = LOWER(first_name) || '.' || LOWER(last_name) || '@company.org';
UPDATE projects SET title = UPPER(title);
UPDATE departments SET name = INITCAP(name);
UPDATE project_assignments SET role_description = 'Senior ' || role_description WHERE hours_allocated > 35;
UPDATE employees SET salary = 100000 WHERE salary > 90000;
UPDATE projects SET priority_level = 3 WHERE priority_level IS NULL;
UPDATE departments SET location = 'Remote' WHERE budget < 100000;
UPDATE employees SET is_active = FALSE WHERE hire_date < '2010-01-01';
UPDATE audit_logs SET description = 'Archived record' WHERE log_id < 5;
UPDATE project_assignments SET hours_allocated = hours_allocated + 5;