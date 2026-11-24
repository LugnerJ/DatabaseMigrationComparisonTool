DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE employee_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(500),
    assigned_date DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50)
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON employee_assignments TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE employee_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
INSERT INTO departments (dept_id, dept_name, dept_location, budget, internal_code) VALUES (1, 'Engineering', 'Building A', 500000.00, 'ENG-01');
INSERT INTO departments (dept_id, dept_name, dept_location, budget, internal_code) VALUES (2, 'Marketing', 'Building B', 250000.00, 'MKT-01');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, '555-0101');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 80000, '555-0102');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, budget_allocation) VALUES (501, 'Cloud Migration', '2023-06-01', '2024-06-01', 1, 101, 100000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, budget_allocation) VALUES (502, 'Social Campaign', '2023-09-01', '2023-12-31', 2, 102, 50000.00);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, target_date, is_completed, description) VALUES (1001, 501, 'Data Backup', '2023-07-01', TRUE, 'Perform initial backup');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, target_date, is_completed, description) VALUES (1002, 501, 'Cloud Deployment', '2024-01-01', FALSE, 'Transition to production');
INSERT INTO employee_assignments (assignment_id, emp_id, project_id, role_description, assigned_date, is_primary) VALUES (5001, 101, 501, 'Lead Architect', '2023-06-01', TRUE);
INSERT INTO employee_assignments (assignment_id, emp_id, project_id, role_description, assigned_date, is_primary) VALUES (5002, 102, 502, 'Marketing Lead', '2023-09-01', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, status, priority) VALUES (9001, 501, 'Configuring AWS', 40, 35, 'COMPLETED', 'HIGH');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, status, priority) VALUES (9002, 501, 'Database optimization', 80, 0, 'IN_PROGRESS', 'MEDIUM');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, status, priority) VALUES (9003, 502, 'Ad creative design', 20, 10, 'IN_PROGRESS', 'LOW');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, status, priority) VALUES (9004, 502, 'Market research', 30, 30, 'COMPLETED', 'MEDIUM');