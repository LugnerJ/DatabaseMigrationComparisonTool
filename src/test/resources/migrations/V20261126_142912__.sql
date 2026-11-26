DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code CHAR(5)
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INT REFERENCES departments(dept_id),
    salary INT,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INT
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_id INT REFERENCES projects(project_id),
    role_description TEXT,
    hours_allocated INT
);
CREATE TABLE department_resources (
    resource_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    resource_name VARCHAR(100),
    quantity INT,
    last_updated TIMESTAMP
);
CREATE TABLE employee_performance (
    performance_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    review_period VARCHAR(50),
    rating INT,
    manager_comments TEXT
);
CREATE TABLE audit_logs (
    log_id INT PRIMARY KEY,
    event_type VARCHAR(50),
    target_table VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(100)
);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN established_date DATE;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_user;
INSERT INTO departments (dept_id, dept_name, budget, location_code) VALUES (1, 'Engineering', 500000.00, 'US-01');
INSERT INTO departments (dept_id, dept_name, budget, location_code) VALUES (2, 'Sales', 300000.00, 'US-02');
INSERT INTO departments (dept_id, dept_name, budget, location_code) VALUES (3, 'HR', 150000.00, 'UK-01');
INSERT INTO employees (emp_id, full_name, email, dept_id, salary) VALUES (101, 'John Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (emp_id, full_name, email, dept_id, salary) VALUES (102, 'Jane Smith', 'jane.smith@corp.com', 1, 105000);
INSERT INTO employees (emp_id, full_name, email, dept_id, salary) VALUES (103, 'Bob Brown', 'bob.brown@corp.com', 2, 80000);
INSERT INTO projects (project_id, project_name, start_date, priority) VALUES (5001, 'Infrastructure Upgrade', '2023-01-01', 1);
INSERT INTO projects (project_id, project_name, start_date, priority) VALUES (5002, 'Cloud Migration', '2023-06-01', 2);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (1, 101, 5001, 'Lead Dev', 40);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (2, 102, 5001, 'Architect', 30);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (3, 103, 5002, 'Sales Lead', 20);
INSERT INTO employee_performance (performance_id, emp_id, review_period, rating) VALUES (9001, 101, 'Q1-2023', 5);
INSERT INTO employee_performance (performance_id, emp_id, review_period, rating) VALUES (9002, 102, 'Q1-2023', 4);
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (1, 'INSERT', 'employees', 'admin');
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (2, 'INSERT', 'projects', 'admin');
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (3, 'INSERT', 'departments', 'admin');
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (4, 'UPDATE', 'employees', 'admin');
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (5, 'UPDATE', 'projects', 'admin');
INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity) VALUES (10, 1, 'Laptops', 50);
INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity) VALUES (11, 1, 'Monitors', 100);
INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity) VALUES (12, 2, 'Phones', 30);
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET priority = 3 WHERE priority = 2;
UPDATE department_resources SET quantity = quantity + 10 WHERE resource_name = 'Laptops';
UPDATE employee_performance SET manager_comments = 'Outstanding performance' WHERE rating = 5;
UPDATE departments SET budget = budget * 1.05 WHERE dept_name = 'Engineering';
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (6, 'BATCH_UPDATE', 'employees', 'system');
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (7, 'BATCH_UPDATE', 'projects', 'system');
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (8, 'BATCH_UPDATE', 'departments', 'system');
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (9, 'BATCH_UPDATE', 'resources', 'system');
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (10, 'BATCH_UPDATE', 'performance', 'system');
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (11, 'MAINTENANCE', 'system', 'admin');
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (12, 'CONFIG', 'system', 'admin');
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (13, 'LOG_ROTATE', 'audit', 'system');
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (14, 'BACKUP', 'all', 'admin');
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (15, 'CLEANUP', 'temp', 'system');
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (16, 'SYNC', 'ldap', 'admin');
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (17, 'ACCESS', 'db', 'security');
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (18, 'STATS', 'db', 'system');
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (19, 'VALIDATION', 'data', 'system');
INSERT INTO audit_logs (log_id, event_type, target_table, actor_name) VALUES (20, 'VERSION_CHECK', 'db', 'admin');