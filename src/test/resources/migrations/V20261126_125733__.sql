DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER
);
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(20),
    executed_at TIMESTAMP,
    changed_by VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;
INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'Sales', 'Building B', 300000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (101, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 75000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 82000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (103, 'Robert', 'Brown', 'robert.brown@example.com', '2019-11-05', 68000.00, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (10, 'Database Migration', '2023-06-01', '2023-12-31', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (11, 'Cloud Infrastructure', '2024-01-01', '2024-06-30', 102);
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1, 10, 101, 'Lead');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (2, 10, 103, 'Support');
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, priority, assigned_to) VALUES (501, 10, 'Schema Cleanup', '2023-07-01', 1, 101);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, priority, assigned_to) VALUES (502, 10, 'Data Export', '2023-08-01', 2, 103);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, priority, assigned_to) VALUES (503, 11, 'Provisioning', '2024-02-01', 1, 102);
INSERT INTO audit_logs (log_id, table_name, operation, executed_at, changed_by) VALUES (1, 'employees', 'INSERT', CURRENT_TIMESTAMP, 'admin');
INSERT INTO audit_logs (log_id, table_name, operation, executed_at, changed_by) VALUES (2, 'projects', 'INSERT', CURRENT_TIMESTAMP, 'admin');
INSERT INTO audit_logs (log_id, table_name, operation, executed_at, changed_by) VALUES (3, 'project_tasks', 'INSERT', CURRENT_TIMESTAMP, 'admin');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
UPDATE employees SET active = TRUE WHERE employee_id > 0;
UPDATE projects SET status = 'IN_PROGRESS' WHERE project_id > 0;
UPDATE departments SET phone_number = '555-0101' WHERE department_id = 1;
UPDATE departments SET phone_number = '555-0102' WHERE department_id = 2;
INSERT INTO audit_logs (log_id, table_name, operation, executed_at, changed_by) VALUES (4, 'employees', 'UPDATE', CURRENT_TIMESTAMP, 'admin');
INSERT INTO audit_logs (log_id, table_name, operation, executed_at, changed_by) VALUES (5, 'projects', 'UPDATE', CURRENT_TIMESTAMP, 'admin');
INSERT INTO audit_logs (log_id, table_name, operation, executed_at, changed_by) VALUES (6, 'departments', 'UPDATE', CURRENT_TIMESTAMP, 'admin');
CREATE TABLE employee_contacts (contact_id INTEGER PRIMARY KEY, employee_id INTEGER REFERENCES employees(employee_id), phone VARCHAR(20));
CREATE TABLE department_stats (stat_id INTEGER PRIMARY KEY, department_id INTEGER REFERENCES departments(department_id), headcount INTEGER);
CREATE TABLE project_budget_logs (log_id INTEGER PRIMARY KEY, project_id INTEGER REFERENCES projects(project_id), amount NUMERIC(15, 2));
INSERT INTO employee_contacts (contact_id, employee_id, phone) VALUES (1, 101, '555-1234');
INSERT INTO employee_contacts (contact_id, employee_id, phone) VALUES (2, 102, '555-5678');
INSERT INTO department_stats (stat_id, department_id, headcount) VALUES (1, 1, 2);
INSERT INTO department_stats (stat_id, department_id, headcount) VALUES (2, 2, 1);
INSERT INTO project_budget_logs (log_id, project_id, amount) VALUES (1, 10, 50000.00);
GRANT ALL PRIVILEGES ON TABLE employee_contacts TO application_user;
GRANT ALL PRIVILEGES ON TABLE department_stats TO application_user;
GRANT ALL PRIVILEGES ON TABLE project_budget_logs TO application_user;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
INSERT INTO audit_logs (log_id, table_name, operation, executed_at, changed_by) VALUES (7, 'project_tasks', 'UPDATE', CURRENT_TIMESTAMP, 'admin');
INSERT INTO audit_logs (log_id, table_name, operation, executed_at, changed_by) VALUES (8, 'employees', 'UPDATE', CURRENT_TIMESTAMP, 'admin');
INSERT INTO audit_logs (log_id, table_name, operation, executed_at, changed_by) VALUES (9, 'projects', 'UPDATE', CURRENT_TIMESTAMP, 'admin');
INSERT INTO audit_logs (log_id, table_name, operation, executed_at, changed_by) VALUES (10, 'departments', 'UPDATE', CURRENT_TIMESTAMP, 'admin');