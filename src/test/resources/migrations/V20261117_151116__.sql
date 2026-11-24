DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS system_auditor;
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_limit DECIMAL(15, 2)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(100),
    due_date DATE
);
CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(100),
    quantity INTEGER
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority INTEGER,
    assigned_date DATE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    hours_allocated INTEGER
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO system_auditor;
INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (2, 'HR', 'London', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.s@company.com', '2021-03-22', 92000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Alice', 'Brown', 'a.brown@company.com', '2019-07-11', 60000, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (9001, 5001, 'Database Prep', '2023-04-01');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (9002, 5001, 'Frontend Launch', '2023-08-01');
INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity) VALUES (7001, 1, 'Server Rack', 10);
INSERT INTO employee_tasks (task_id, emp_id, task_description, priority, assigned_date) VALUES (8001, 101, 'Fix API Latency', 1, '2023-02-10');
INSERT INTO employee_tasks (task_id, emp_id, task_description, priority, assigned_date) VALUES (8002, 102, 'Refactor UI', 2, '2023-02-15');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated) VALUES (6001, 5001, 101, 'Lead Dev', 160);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated) VALUES (6002, 5001, 102, 'UI Developer', 120);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN estimated_cost DECIMAL(15, 2);
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE employee_tasks ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 2;
UPDATE employees SET manager_id = 101 WHERE emp_id = 102;
UPDATE projects SET priority_level = 1, estimated_cost = 150000.00 WHERE project_id = 5001;
DELETE FROM department_resources WHERE quantity = 0;
INSERT INTO departments (dept_id, dept_name, location, budget_limit, internal_code) VALUES (3, 'Marketing', 'Berlin', 300000.00, 'MKT-01');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, manager_id) VALUES (104, 'Bob', 'Wilson', 'b.wilson@company.com', '2022-05-10', 70000, 3, 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level, estimated_cost) VALUES (5002, 'Global Ads', '2023-06-01', '2024-06-01', 'Active', 2, 80000.00);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (9003, 5002, 'Media Plan', '2023-07-01');
INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity) VALUES (7002, 3, 'Ad Server', 5);
INSERT INTO employee_tasks (task_id, emp_id, task_description, priority, assigned_date) VALUES (8003, 103, 'Onboarding process', 3, '2023-05-20');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated) VALUES (6003, 5002, 104, 'Campaign Manager', 200);