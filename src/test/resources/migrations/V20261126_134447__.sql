DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INT,
    hire_date DATE,
    department_id INT REFERENCES departments(id)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    description TEXT,
    status VARCHAR(50),
    deadline DATE
);
CREATE TABLE employee_projects (
    employee_id INT REFERENCES employees(id),
    project_id INT REFERENCES projects(id),
    assigned_role VARCHAR(100),
    PRIMARY KEY (employee_id, project_id)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 85000, '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', 70000, '2021-03-22', 1);
INSERT INTO projects (project_code, title, start_date, end_date, priority) VALUES ('PRJ-001', 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_code, title, start_date, end_date, priority) VALUES ('PRJ-002', 'Data Analytics', '2023-06-01', '2024-06-01', 2);
INSERT INTO project_tasks (project_id, task_name, description, status, deadline) VALUES (1, 'Refactor Auth', 'Refactor the authentication module', 'In Progress', '2023-11-01');
INSERT INTO project_tasks (project_id, task_name, description, status, deadline) VALUES (1, 'Database Indexing', 'Create indexes for performance', 'Pending', '2023-12-01');
INSERT INTO project_tasks (project_id, task_name, description, status, deadline) VALUES (2, 'Dashboard Setup', 'Configure analytics dashboard', 'Pending', '2024-01-15');
INSERT INTO employee_projects (employee_id, project_id, assigned_role) VALUES (1, 1, 'Lead Architect');
INSERT INTO employee_projects (employee_id, project_id, assigned_role) VALUES (2, 2, 'Data Analyst');
INSERT INTO project_assignments (project_id, employee_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, employee_id) VALUES (2, 2);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_hours INT;
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('HR', 'Building C', 100000.00, 'HR-DEPT');
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id, active) VALUES ('Charlie', 'Davis', 'charlie@company.com', 65000, '2022-05-10', 2, TRUE);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id, active) VALUES ('Diana', 'Prince', 'diana@company.com', 95000, '2019-11-20', 1, TRUE);
INSERT INTO projects (project_code, title, start_date, end_date, priority, estimated_hours) VALUES ('PRJ-003', 'Mobile App', '2023-09-01', '2024-03-01', 1, 400);
INSERT INTO project_tasks (project_id, task_name, description, status, deadline) VALUES (3, 'UI Prototype', 'Draw wireframes', 'Completed', '2023-10-01');
INSERT INTO employee_projects (employee_id, project_id, assigned_role) VALUES (3, 3, 'Designer');
INSERT INTO project_assignments (project_id, employee_id) VALUES (3, 3);
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET estimated_hours = 200 WHERE project_code = 'PRJ-001';
UPDATE project_tasks SET status = 'Completed' WHERE task_name = 'Refactor Auth';
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Legal', 'Building D', 300000.00, 'LG-DEPT');
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id, active) VALUES ('Edward', 'Norton', 'ed@company.com', 110000, '2018-02-14', 3, TRUE);
INSERT INTO projects (project_code, title, start_date, end_date, priority, estimated_hours) VALUES ('PRJ-004', 'Compliance Audit', '2023-10-01', '2024-01-01', 3, 150);
INSERT INTO project_tasks (project_id, task_name, description, status, deadline) VALUES (4, 'Policy Review', 'Review company policies', 'Pending', '2023-12-15');
INSERT INTO employee_projects (employee_id, project_id, assigned_role) VALUES (4, 4, 'Legal Advisor');
INSERT INTO project_assignments (project_id, employee_id) VALUES (4, 4);
UPDATE departments SET budget = budget + 50000 WHERE name = 'Marketing';
UPDATE employees SET email = 'c.davis@company.com' WHERE email = 'charlie@company.com';
DELETE FROM project_tasks WHERE task_name = 'Database Indexing' AND status = 'Pending';
INSERT INTO project_tasks (project_id, task_name, description, status, deadline) VALUES (1, 'DB Optimization', 'Perform vacuum and analyze', 'In Progress', '2023-12-05');
UPDATE projects SET title = 'Advanced Data Analytics' WHERE project_code = 'PRJ-002';
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Support', 'Building E', 150000.00, 'SUP-DEPT');
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id, active) VALUES ('Fiona', 'Gallagher', 'fiona@company.com', 55000, '2023-01-05', 4, TRUE);
INSERT INTO projects (project_code, title, start_date, end_date, priority, estimated_hours) VALUES ('PRJ-005', 'Client Outreach', '2023-11-01', '2024-05-01', 2, 300);
INSERT INTO project_tasks (project_id, task_name, description, status, deadline) VALUES (5, 'Email Campaign', 'Launch newsletter', 'Pending', '2023-12-20');
INSERT INTO employee_projects (employee_id, project_id, assigned_role) VALUES (5, 5, 'Support Lead');
INSERT INTO project_assignments (project_id, employee_id) VALUES (5, 5);
UPDATE employees SET salary = salary * 1.05 WHERE salary < 60000;
UPDATE projects SET priority = 1 WHERE priority = 2;
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Operations', 'Building F', 400000.00, 'OPS-DEPT');
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id, active) VALUES ('George', 'Costanza', 'george@company.com', 75000, '2022-07-20', 5, TRUE);
INSERT INTO projects (project_code, title, start_date, end_date, priority, estimated_hours) VALUES ('PRJ-006', 'Infrastructure Upgrade', '2023-12-01', '2024-06-01', 1, 600);
INSERT INTO project_tasks (project_id, task_name, description, status, deadline) VALUES (6, 'Server Replacement', 'Migrate to new hardware', 'Pending', '2024-02-01');
INSERT INTO employee_projects (employee_id, project_id, assigned_role) VALUES (6, 6, 'SysAdmin');
INSERT INTO project_assignments (project_id, employee_id) VALUES (6, 6);
UPDATE departments SET office_location = 'Building A-Annex' WHERE name = 'Engineering';
UPDATE employees SET active = FALSE WHERE first_name = 'Bob';
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Sales', 'Building B', 200000.00, 'SLS-DEPT');
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id, active) VALUES ('Hannah', 'Abbott', 'hannah@company.com', 60000, '2023-02-10', 6, TRUE);
INSERT INTO projects (project_code, title, start_date, end_date, priority, estimated_hours) VALUES ('PRJ-007', 'Quarterly Sales Drive', '2024-01-01', '2024-04-01', 2, 250);
INSERT INTO project_tasks (project_id, task_name, description, status, deadline) VALUES (7, 'Cold Calling', 'Contact prospective clients', 'Pending', '2024-02-15');
INSERT INTO employee_projects (employee_id, project_id, assigned_role) VALUES (7, 7, 'Sales Representative');
INSERT INTO project_assignments (project_id, employee_id) VALUES (7, 7)