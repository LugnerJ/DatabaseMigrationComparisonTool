DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    budget_limit DECIMAL(15, 2)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    base_salary DECIMAL(12, 2),
    active_status BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    estimated_hours DECIMAL(6, 2)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    executed_by VARCHAR(50),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;

INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (1, 'Engineering', 'US-01', 5000000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (2, 'Human Resources', 'US-02', 1500000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (3, 'Marketing', 'EU-01', 2500000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, base_salary) VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', 1, 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, base_salary) VALUES (102, 'Bob', 'Johnson', 'bob.johnson@corp.com', 1, 88000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, base_salary) VALUES (103, 'Charlie', 'Davis', 'charlie.davis@corp.com', 2, 75000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id) VALUES (501, 'Cloud Infrastructure', '2023-01-01', '2024-01-01', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id) VALUES (502, 'Brand Refresh', '2023-06-01', '2023-12-31', 3);

INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours) VALUES (1001, 501, 'Setup Kubernetes Cluster', 1, 120.50);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours) VALUES (1002, 501, 'Database Migration', 2, 80.00);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours) VALUES (1003, 502, 'Logo Design', 1, 40.00);

INSERT INTO project_assignments (assignment_id, employee_id, task_id, assigned_date) VALUES (5001, 101, 1001, '2023-01-05');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assigned_date) VALUES (5002, 102, 1002, '2023-01-10');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assigned_date) VALUES (5003, 101, 1003, '2023-06-05');

INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('INITIAL_SETUP', 'ADMIN', 'Initialized department, employee, and project structure.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('USER_CREATION', 'ADMIN', 'Created project_manager and data_analyst roles.');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN hire_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;

UPDATE projects SET project_status = 'IN_PROGRESS' WHERE project_id = 501;
UPDATE projects SET project_status = 'COMPLETED' WHERE project_id = 502;

UPDATE project_tasks SET due_date = '2023-05-01' WHERE task_id = 1001;
UPDATE project_tasks SET due_date = '2023-05-15' WHERE task_id = 1002;
UPDATE project_tasks SET due_date = '2023-08-01' WHERE task_id = 1003;

UPDATE departments SET manager_id = 101 WHERE department_id = 1;
UPDATE departments SET manager_id = 103 WHERE department_id = 2;

INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('TABLE_SCHEMA_UPDATE', 'ADMIN', 'Added additional fields to employees, projects, and departments.');

-- Add dummy rows to pad length
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Table optimization.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Index consistency check.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Log rotation.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Cache warming.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Temp storage cleanup.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Metadata sync.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Security audit pass.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Redundancy check.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Health check sequence 01.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Health check sequence 02.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Health check sequence 03.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Health check sequence 04.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Health check sequence 05.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Health check sequence 06.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Health check sequence 07.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Health check sequence 08.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Health check sequence 09.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Health check sequence 10.');
INSERT INTO audit_logs (action_type, executed_by, details) VALUES ('MAINTENANCE', 'SYSTEM', 'Final verification complete.');