DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    head_of_department VARCHAR(255),
    established_date DATE,
    internal_code CHAR(5),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    manager_id INTEGER,
    status VARCHAR(50),
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_total NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2),
    complexity_level INTEGER
);
CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_type VARCHAR(100),
    quantity INTEGER,
    last_maintenance DATE,
    storage_location VARCHAR(255)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    allocation_percentage NUMERIC(5, 2)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(50),
    executed_by VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    query_details TEXT
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_resources TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON department_resources TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_note TEXT;
ALTER TABLE departments ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_pct NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE employee_performance ADD COLUMN training_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE department_resources ADD COLUMN supplier_info VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN host_info VARCHAR(255);
INSERT INTO departments (dept_id, dept_name, location, budget_allocation, head_of_department, established_date, internal_code) VALUES (1, 'Engineering', 'Building A', 500000.00, 'Alice Smith', '2020-01-01', 'ENG01');
INSERT INTO departments (dept_id, dept_name, location, budget_allocation, head_of_department, established_date, internal_code) VALUES (2, 'HR', 'Building B', 100000.00, 'Bob Jones', '2020-02-01', 'HR002');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title, phone_number, status) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2021-03-15', 85000.00, 1, 'Senior Developer', '555-0101', 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title, phone_number, status) VALUES (102, 'Jane', 'Roe', 'jane.roe@corp.com', '2021-04-10', 92000.00, 1, 'Team Lead', '555-0102', 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, budget_total, dept_id) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 150000.00, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours, complexity_level) VALUES (1001, 500, 'Design Phase', 101, '2023-03-01', TRUE, 40.00, 5);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours, complexity_level) VALUES (1002, 500, 'Development', 102, '2023-06-01', FALSE, 120.00, 8);
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments, reviewer_id) VALUES (9001, 101, '2023-07-01', 5, 'Excellent contribution', 102);
INSERT INTO department_resources (resource_id, dept_id, resource_type, quantity, last_maintenance, storage_location) VALUES (8001, 1, 'Server Rack', 10, '2023-01-15', 'Server Room');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, allocation_percentage) VALUES (7001, 101, 500, 'Backend Developer', 100.00);
INSERT INTO audit_logs (table_name, operation_type, executed_by, query_details) VALUES ('projects', 'INSERT', 'admin', 'Inserted Cloud Migration project');