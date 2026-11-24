DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    total_budget NUMERIC(15, 2),
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    joined_date DATE DEFAULT CURRENT_DATE,
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    priority_level INTEGER,
    category VARCHAR(50)
);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1200000.00, 'London');

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, role_title) 
VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 1, '2020-01-15', 95000.00, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, role_title) 
VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', 2, '2019-05-22', 75000.00, 'HR Specialist');

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

INSERT INTO projects (project_name, status, priority, manager_id, total_budget) 
VALUES ('Cloud Migration', 'In Progress', 1, 1, 250000.00);

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_level) 
VALUES (1, 'Setup Kubernetes', 1, '2024-12-31', 40, 1);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE status = 'Finished';

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);

COMMENT ON TABLE projects IS 'Main repository for corporate projects';
COMMENT ON COLUMN projects.total_budget IS 'Allocated budget in USD';

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, role_title) 
VALUES ('Charlie', 'Brown', 'charlie@corp.com', 1, '2023-02-10', 80000.00, 'Junior Developer');

UPDATE departments SET budget = budget + 100000.00 WHERE name = 'Engineering';

DELETE FROM project_tasks WHERE title = 'Cleanup';

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_level) 
VALUES (1, 'Refactor Auth', 1, '2025-01-15', 20, 2);

SELECT * FROM employees WHERE salary > 70000;
SELECT * FROM projects WHERE priority < 3;

ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE company_departments RENAME TO departments;

INSERT INTO departments (name, budget, location) VALUES ('Marketing', 800000.00, 'Paris');

UPDATE projects SET progress_percentage = 50 WHERE project_id = 1;
UPDATE projects SET confidential = FALSE WHERE project_id = 1;

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_level) 
VALUES (1, 'Write Documentation', 2, '2025-02-01', 10, 3);

UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 1;

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Project Auditor');

UPDATE employees SET office_building = 'Building A' WHERE emp_id = 1;
UPDATE employees SET office_building = 'Building B' WHERE emp_id = 2;

CREATE INDEX idx_dept_name ON departments(name);

SELECT count(*) FROM employees;

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, role_title) 
VALUES ('Diana', 'Prince', 'diana@corp.com', 1, '2022-11-20', 92000.00, 'DevOps Engineer');

UPDATE projects SET total_budget = 300000.00 WHERE project_id = 1;

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_level) 
VALUES (1, 'Integrate APIs', 3, '2025-03-01', 30, 1);

UPDATE projects SET description = 'Migration of legacy systems to AWS' WHERE project_id = 1;

SELECT * FROM departments WHERE budget > 500000;

ALTER TABLE projects ADD COLUMN project_lead_notes TEXT;

INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000.00, 'Berlin');

UPDATE employees SET contact_number = '555-0101' WHERE emp_id = 1;

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 3, 'Backend Developer');

UPDATE project_tasks SET difficulty_score = 5 WHERE task_id = 1;

SELECT * FROM project_tasks ORDER BY due_date DESC;

UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, role_title) 
VALUES ('Edward', 'Norton', 'edward@corp.com', 3, '2024-01-05', 65000.00, 'Sales Rep');

UPDATE projects SET client_name = 'Acme Corp' WHERE project_id = 1;

SELECT * FROM employees WHERE role_title LIKE '%Developer%';

UPDATE project_tasks SET notes = 'Need to consult with architecture team' WHERE task_id = 1;

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_level) 
VALUES (1, 'Final Review', 1, '2025-04-01', 5, 1);

UPDATE projects SET priority = 2 WHERE project_id = 1;

SELECT SUM(salary) FROM employees;

UPDATE employees SET salary = 98000.00 WHERE emp_id = 1;

INSERT INTO departments (name, budget, location) VALUES ('Legal', 300000.00, 'Chicago');

UPDATE project_tasks SET completed = TRUE WHERE task_id = 1;

SELECT * FROM project_tasks WHERE completed = TRUE;

INSERT INTO projects (project_name, status, priority, manager_id, total_budget) 
VALUES ('Q2 Sales Outreach', 'Planned', 3, 2, 50000.00);

UPDATE employees SET office_building = 'Building C' WHERE emp_id = 3;

SELECT * FROM projects WHERE status = 'Planned';

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_level) 
VALUES (2, 'Email Campaign Setup', 4, '2025-05-01', 15, 2);

UPDATE departments SET internal_code = 'SAL-01' WHERE name = 'Sales';

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Sales Lead');

SELECT * FROM employees JOIN departments ON employees.dept_id = departments.dept_id;

UPDATE projects SET progress_percentage = 10 WHERE project_id = 2;

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_level) 
VALUES (2, 'Lead Generation', 4, '2025-05-15', 20, 2);

UPDATE employees SET salary = 68000.00 WHERE emp_id = 4;

SELECT * FROM project_tasks WHERE project_id = 2;

UPDATE projects SET description = 'Outreach for Q2' WHERE project_id = 2;

SELECT * FROM employees WHERE hire_date > '2023-01-01';

UPDATE departments SET budget = 450000.00 WHERE name = 'Sales';

SELECT * FROM projects ORDER BY total_budget DESC;

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_level) 
VALUES (2, 'Meeting with Clients', 4, '2025-06-01', 5, 3);

UPDATE projects SET client_name = 'Globex Inc' WHERE project_id = 2;

SELECT * FROM employees WHERE dept_id = 1;

UPDATE employees SET contact_number = '555-0202' WHERE emp_id = 4;

SELECT * FROM project_tasks WHERE priority_level = 1;

UPDATE projects SET status = 'Active' WHERE project_id = 2;

SELECT * FROM projects WHERE manager_id = 2;

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Manager');

SELECT * FROM departments;

SELECT * FROM employees;

SELECT * FROM projects;

SELECT * FROM project_tasks;

SELECT * FROM project_members;

UPDATE projects SET progress_percentage = 20 WHERE project_id = 2;

SELECT * FROM employees WHERE last_name = 'Smith';

UPDATE projects SET confidential = TRUE WHERE project_id = 2;

SELECT * FROM departments ORDER BY budget ASC;

UPDATE project_tasks SET difficulty_score = 3 WHERE task_id = 2;

SELECT * FROM employees WHERE salary < 80000;

UPDATE projects SET project_lead_notes = 'High priority' WHERE project_id = 2;

SELECT * FROM project_tasks WHERE due_date < '2025-06-01';

UPDATE employees SET salary = salary + 1000 WHERE emp_id = 4;

SELECT * FROM projects WHERE end_date IS NULL;

UPDATE departments SET location = 'Washington' WHERE name = 'Legal';

SELECT * FROM employees ORDER BY hire_date ASC;

UPDATE projects SET priority = 1 WHERE project_id = 2;

SELECT * FROM project_tasks WHERE actual_hours IS NULL;

UPDATE employees SET role_title = 'Senior Sales Rep' WHERE emp_id = 4;

SELECT * FROM projects WHERE status IN ('Active', 'In Progress');

UPDATE departments SET budget = 350000 WHERE name = 'Legal';

SELECT * FROM employees WHERE office_building = 'Building A';

UPDATE projects SET status = 'On Hold' WHERE project_id = 1;

SELECT * FROM project_tasks WHERE category IS NULL;

UPDATE employees SET dept_id = 2 WHERE emp_id = 4;

SELECT * FROM departments WHERE name LIKE 'Eng%';

UPDATE projects SET progress_percentage = 5 WHERE project_id = 2;

SELECT * FROM employees WHERE email LIKE '%@corp.com';

UPDATE projects SET priority = 2 WHERE project_id = 1;

SELECT * FROM projects;