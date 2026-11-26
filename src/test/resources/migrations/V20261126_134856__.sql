DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Chicago', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice.smith@company.com', 1, '2022-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob.jones@company.com', 2, '2023-03-22', 65000.00);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status) VALUES ('Database Migration', 'Migrating legacy system', '2024-01-01', '2024-12-31', 100000.00, 'In Progress');
INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (1, 'Schema Design', '2024-03-01', TRUE);
INSERT INTO project_tasks (milestone_id, task_name, priority, assigned_to) VALUES (1, 'Create tables', 1, 1);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'London', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie.b@company.com', 3, '2021-06-01', 55000.00);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status) VALUES ('Cloud Infra', 'Cloud migration', '2024-05-01', '2025-05-01', 200000.00, 'Planned');
INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (2, 'Setup VPC', '2024-06-01', FALSE);
INSERT INTO project_tasks (milestone_id, task_name, priority, assigned_to) VALUES (2, 'Provisioning', 2, 1);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 1, 'Cloud Architect');
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE status = 'In Progress' AND project_id = 1;
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Berlin', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Dana', 'White', 'dana.w@company.com', 4, '2020-02-10', 70000.00);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status) VALUES ('Sales Portal', 'Portal development', '2024-07-01', '2024-12-01', 50000.00, 'Planned');
INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (3, 'UI Design', '2024-08-01', FALSE);
INSERT INTO project_tasks (milestone_id, task_name, priority, assigned_to) VALUES (3, 'Draft mockups', 3, 2);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 2, 'Designer');
UPDATE departments SET budget = budget + 50000.00 WHERE name = 'Engineering';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'alice.smith@company.com';
UPDATE projects SET version_tag = 'v1.0' WHERE title = 'Database Migration';
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Paris', 200000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Eve', 'Adams', 'eve.a@company.com', 5, '2019-11-12', 90000.00);
INSERT INTO project_tasks (milestone_id, task_name, priority, assigned_to) VALUES (3, 'Review Legal', 1, 2);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 2, 'Project Lead');
UPDATE employees SET salary = salary * 1.02 WHERE hire_date < '2022-01-01';
UPDATE projects SET status = 'Active' WHERE status = 'Planned' AND start_date >= '2024-05-01';
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
INSERT INTO departments (name, location, budget, region) VALUES ('Security', 'Tokyo', 400000.00, 'APAC');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, office_building) VALUES ('Frank', 'Castle', 'f.castle@company.com', 6, '2023-01-01', 95000.00, 'HQ-B');
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status, version_tag) VALUES ('Security Audit', 'System assessment', '2024-09-01', '2024-10-01', 20000.00, 'Planned', 'v0.1');
INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (4, 'Initial scan', '2024-09-15', FALSE);
INSERT INTO project_tasks (milestone_id, task_name, priority, assigned_to) VALUES (4, 'Log review', 1, 3);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 3, 'Security Analyst');
UPDATE departments SET region = 'North America' WHERE location IN ('New York', 'Chicago');
UPDATE departments SET region = 'EMEA' WHERE location IN ('London', 'Paris');
UPDATE employees SET office_building = 'HQ-A' WHERE office_building IS NULL;
UPDATE employees SET salary = 100000.00 WHERE email = 'f.castle@company.com';
UPDATE projects SET status = 'Active' WHERE title = 'Security Audit';
INSERT INTO departments (name, location, budget, region) VALUES ('Ops', 'Seoul', 200000.00, 'APAC');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, office_building) VALUES ('Grace', 'Hopper', 'g.hopper@company.com', 7, '2024-02-01', 110000.00, 'HQ-C');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 4, 'Consultant');
INSERT INTO project_tasks (milestone_id, task_name, priority, assigned_to) VALUES (4, 'Optimization', 2, 4);
UPDATE employees SET salary = salary * 1.10 WHERE email = 'g.hopper@company.com';
UPDATE projects SET budget_allocated = budget_allocated + 5000.00 WHERE title = 'Security Audit';
INSERT INTO departments (name, location, budget, region) VALUES ('Support', 'Toronto', 120000.00, 'North America');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, office_building) VALUES ('Hank', 'Pym', 'h.pym@company.com', 8, '2023-08-01', 60000.00, 'HQ-A');
INSERT INTO project_tasks (milestone_id, task_name, priority, assigned_to) VALUES (3, 'Feedback report', 2, 5);
UPDATE departments SET budget = budget + 10000.00 WHERE name = 'Support';
UPDATE employees SET phone_number = '555-9999' WHERE email = 'h.pym@company.com';
UPDATE projects SET status = 'Finished' WHERE title = 'Security Audit';
INSERT INTO departments (name, location, budget, region) VALUES ('R&D', 'Munich', 600000.00, 'EMEA');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, office_building) VALUES ('Ivy', 'Pepper', 'i.pepper@company.com', 9, '2024-03-01', 120000.00, 'HQ-C');
INSERT INTO project_tasks (milestone_id, task_name, priority, assigned_to) VALUES (2, 'Research phase', 1, 6);
UPDATE employees SET salary = salary + 5000.00 WHERE email = 'i.pepper@company.com';
UPDATE projects SET budget_allocated = 250000.00 WHERE title = 'Cloud Infra';
INSERT INTO departments (name, location, budget, region) VALUES ('Design', 'Milan', 150000.00, 'EMEA');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, office_building) VALUES ('Jack', 'Frost', 'j.frost@company.com', 10, '2024-04-01', 75000.00, 'HQ-B');
INSERT INTO project_tasks (milestone_id, task_name, priority, assigned_to) VALUES (3, 'Logo design', 1, 7);
UPDATE projects SET version_tag = 'v1.1' WHERE title = 'Sales Portal';
UPDATE employees SET phone_number = '555-1234' WHERE email = 'j.frost@company.com'