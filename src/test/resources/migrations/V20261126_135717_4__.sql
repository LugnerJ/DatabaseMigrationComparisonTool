DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(50),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    estimated_hours INTEGER,
    assigned_employee_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_assignments TO analyst_user;
GRANT manager_role TO analyst_user;
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (1, 'Engineering', 'US-NY', 500000);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (2, 'Marketing', 'US-CA', 250000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 80000);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (500, 'Data Migration', '2023-06-01', '2023-12-31', 101, 'ACTIVE');
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours, assigned_employee_id) VALUES (1001, 500, 'Schema design', 1, 40, 101);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours, assigned_employee_id) VALUES (1002, 500, 'Data ingestion', 2, 80, 102);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (1, 500, 101, 'Lead Architect', 120);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (2, 500, 102, 'Data Analyst', 200);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (3, 'HR', 'US-TX', 150000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, '2022-05-10', 70000);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (501, 'Company Retreat', '2024-01-10', '2024-01-15', 103, 'PLANNING');
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours, assigned_employee_id) VALUES (1003, 501, 'Venue booking', 3, 20, 103);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (3, 501, 103, 'Coordinator', 30);
UPDATE departments SET budget = budget * 1.10 WHERE department_id = 1;
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET status = 'COMPLETED' WHERE project_id = 500 AND end_date < CURRENT_DATE;
UPDATE project_tasks SET priority_level = 1 WHERE estimated_hours > 50;
UPDATE project_assignments SET hours_allocated = hours_allocated + 10 WHERE role_description = 'Lead Architect';
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (4, 'Finance', 'US-FL', 300000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4, '2023-02-01', 110000);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (502, 'Budget Audit', '2024-02-01', '2024-03-01', 104, 'ACTIVE');
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours, assigned_employee_id) VALUES (1004, 502, 'Review Ledger', 1, 60, 104);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (4, 502, 104, 'Auditor', 60);
UPDATE departments SET budget = budget - 5000 WHERE department_id = 4;
UPDATE employees SET job_level = 2 WHERE salary > 90000;
UPDATE projects SET priority_score = 10 WHERE status = 'ACTIVE';
UPDATE project_tasks SET due_date = '2024-04-01' WHERE task_id = 1004;
UPDATE project_assignments SET role_description = 'Senior Auditor' WHERE assignment_id = 4;
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (5, 'Operations', 'US-WA', 400000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (105, 'Edward', 'Norton', 'edward@company.com', 5, '2023-04-15', 85000);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (503, 'Logistics Update', '2024-03-01', '2024-06-01', 105, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours, assigned_employee_id) VALUES (1005, 503, 'Update Route Maps', 2, 30, 105);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (5, 503, 105, 'Logistics Lead', 45);
UPDATE employees SET emergency_contact = 'None' WHERE employee_id = 105;
UPDATE projects SET priority_score = 5 WHERE status = 'PENDING';
UPDATE departments SET internal_code = 'FIN-01' WHERE department_id = 4;
UPDATE departments SET internal_code = 'HR-01' WHERE department_id = 3;
UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE department_id = 2;
UPDATE departments SET internal_code = 'OPS-01' WHERE department_id = 5;
UPDATE project_tasks SET due_date = '2024-05-01' WHERE task_id = 1005;
UPDATE employees SET middle_name = 'James' WHERE employee_id = 101;
UPDATE employees SET middle_name = 'Alan' WHERE employee_id = 102;
UPDATE employees SET middle_name = 'Beth' WHERE employee_id = 103;
UPDATE employees SET middle_name = 'Marie' WHERE employee_id = 104;
UPDATE employees SET middle_name = 'John' WHERE employee_id = 105;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
UPDATE projects SET project_type = 'Technical' WHERE project_id = 500;
UPDATE projects SET project_type = 'Administrative' WHERE project_id = 501;
UPDATE projects SET project_type = 'Compliance' WHERE project_id = 502;
UPDATE projects SET project_type = 'Infrastructure' WHERE project_id = 503;
INSERT INTO departments (department_id, department_name, location_code, budget, internal_code) VALUES (6, 'Research', 'US-MA', 600000, 'RND-01');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, middle_name, job_level) VALUES (106, 'Frank', 'Castle', 'frank@company.com', 6, '2023-07-01', 92000, 'William', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority_score, project_type) VALUES (504, 'AI Prototype', '2024-05-01', '2024-12-01', 106, 'ACTIVE', 10, 'Technical');
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours, assigned_employee_id, due_date) VALUES (1006, 504, 'Model Training', 1, 200, 106, '2024-11-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (6, 504, 106, 'Lead Researcher', 250)