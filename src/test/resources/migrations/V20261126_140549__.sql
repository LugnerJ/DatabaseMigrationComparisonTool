DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS task_details;
DROP TABLE IF EXISTS department_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS read_only_role;
DROP USER IF EXISTS alice;
DROP USER IF EXISTS bob;
DROP USER IF EXISTS charlie;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    status VARCHAR(20)
);
CREATE TABLE department_projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    priority INTEGER
);
CREATE TABLE task_details (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES department_projects(project_id),
    description TEXT,
    estimated_hours INTEGER,
    complexity_level VARCHAR(20)
);
CREATE TABLE employee_tasks (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES task_details(task_id),
    assigned_date DATE,
    completion_date DATE
);
CREATE TABLE project_assignments (
    record_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES department_projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100)
);
CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE read_only_role;
CREATE USER alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER charlie WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_role;
GRANT SELECT, INSERT, UPDATE ON employees, department_projects, task_details TO employee_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT manager_role TO alice;
GRANT employee_role TO bob;
GRANT read_only_role TO charlie;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'IT', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'London', 200000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Finance', 'Tokyo', 750000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, status) VALUES (101, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 1, 85000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, status) VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', '2021-03-22', 1, 92000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, status) VALUES (103, 'Robert', 'Brown', 'r.brown@company.com', '2019-07-10', 2, 65000, 'Active');
INSERT INTO department_projects (project_id, project_name, dept_id, start_date, end_date, priority) VALUES (10, 'Migration', 1, '2023-01-01', '2023-12-31', 1);
INSERT INTO department_projects (project_id, project_name, dept_id, start_date, end_date, priority) VALUES (11, 'Audit', 3, '2023-06-01', '2023-09-01', 2);
INSERT INTO task_details (task_id, project_id, description, estimated_hours, complexity_level) VALUES (500, 10, 'Database Schema Update', 40, 'High');
INSERT INTO task_details (task_id, project_id, description, estimated_hours, complexity_level) VALUES (501, 10, 'User Access Management', 20, 'Medium');
INSERT INTO task_details (task_id, project_id, description, estimated_hours, complexity_level) VALUES (502, 11, 'Annual Financial Audit', 120, 'Critical');
INSERT INTO employee_tasks (assignment_id, emp_id, task_id, assigned_date, completion_date) VALUES (1000, 101, 500, '2023-02-01', NULL);
INSERT INTO employee_tasks (assignment_id, emp_id, task_id, assigned_date, completion_date) VALUES (1001, 102, 501, '2023-02-05', NULL);
INSERT INTO project_assignments (record_id, project_id, emp_id, role_description) VALUES (2000, 10, 101, 'Lead Developer');
INSERT INTO project_assignments (record_id, project_id, emp_id, role_description) VALUES (2001, 10, 102, 'Security Analyst');
INSERT INTO project_assignments (record_id, project_id, emp_id, role_description) VALUES (2002, 11, 103, 'Compliance Officer');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE department_projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE department_projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE department_projects ADD COLUMN external_client_id INTEGER;
ALTER TABLE department_projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE department_projects ADD COLUMN risk_score INTEGER;
ALTER TABLE task_details ADD COLUMN due_date DATE;
ALTER TABLE task_details ADD COLUMN milestone_flag BOOLEAN;
ALTER TABLE task_details ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_details ADD COLUMN resource_requirements TEXT;
ALTER TABLE task_details ADD COLUMN testing_required BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN priority_status VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN is_overdue BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN comments TEXT;
ALTER TABLE employee_tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN entry_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN security_access_token VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN manager_approval_status VARCHAR(20);