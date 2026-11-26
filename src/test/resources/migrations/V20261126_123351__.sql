DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_allocated INTEGER,
    role_title VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON project_tasks TO employee_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building A', 200000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Operations', 'Building D', 400000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Johnson', 'alice.j@company.com', 2, 60000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Brown', 'bob.b@company.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Charlie', 'Davis', 'charlie.d@company.com', 4, 70000);

INSERT INTO projects (project_name, status, priority) VALUES ('Cloud Migration', 'In Progress', 1);
INSERT INTO projects (project_name, status, priority) VALUES ('Mobile App Redesign', 'Planned', 2);
INSERT INTO projects (project_name, status, priority) VALUES ('Q4 Sales Report', 'On Hold', 3);
INSERT INTO projects (project_name, status, priority) VALUES ('Security Audit', 'Active', 1);
INSERT INTO projects (project_name, status, priority) VALUES ('Internal Portal', 'Completed', 2);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (1, 'Configure VPC', 1, '2023-12-01 10:00:00');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (1, 'Migrate DB', 2, '2023-12-05 17:00:00');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (2, 'Design Mockups', 5, '2024-01-10 09:00:00');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (4, 'Patch Systems', 1, '2023-11-20 12:00:00');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (5, 'User Training', 3, '2023-10-30 08:00:00');

INSERT INTO project_assignments (emp_id, project_id, hours_allocated, role_title) VALUES (1, 1, 120, 'Lead Architect');
INSERT INTO project_assignments (emp_id, project_id, hours_allocated, role_title) VALUES (2, 1, 100, 'DB Administrator');
INSERT INTO project_assignments (emp_id, project_id, hours_allocated, role_title) VALUES (5, 2, 80, 'UI Designer');
INSERT INTO project_assignments (emp_id, project_id, hours_allocated, role_title) VALUES (1, 4, 40, 'Security Lead');
INSERT INTO project_assignments (emp_id, project_id, hours_allocated, role_title) VALUES (3, 5, 20, 'HR Coordinator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE projects ADD COLUMN team_size INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN skill_level INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 5;

UPDATE projects SET manager_id = 1, category = 'IT', team_size = 5, budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET manager_id = 2, category = 'App', team_size = 3, budget_estimate = 25000.00 WHERE project_id = 2;
UPDATE projects SET manager_id = 4, category = 'Sales', team_size = 2, budget_estimate = 5000.00 WHERE project_id = 3;
UPDATE projects SET manager_id = 1, category = 'Security', team_size = 4, budget_estimate = 15000.00 WHERE project_id = 4;
UPDATE projects SET manager_id = 3, category = 'Admin', team_size = 2, budget_estimate = 2000.00 WHERE project_id = 5;

UPDATE project_tasks SET priority_level = 1, estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET priority_level = 2, estimated_hours = 60 WHERE task_id = 2;
UPDATE project_tasks SET priority_level = 1, estimated_hours = 20 WHERE task_id = 3;
UPDATE project_tasks SET priority_level = 3, estimated_hours = 10 WHERE task_id = 4;
UPDATE project_tasks SET priority_level = 2, estimated_hours = 5 WHERE task_id = 5;

UPDATE project_assignments SET active_status = TRUE, start_date = '2023-01-01', end_date = '2023-12-31' WHERE assignment_id = 1;
UPDATE project_assignments SET active_status = TRUE, start_date = '2023-01-01', end_date = '2023-12-31' WHERE assignment_id = 2;
UPDATE project_assignments SET active_status = TRUE, start_date = '2023-02-01', end_date = '2024-06-01' WHERE assignment_id = 3;
UPDATE project_assignments SET active_status = TRUE, start_date = '2023-03-01', end_date = '2023-05-01' WHERE assignment_id = 4;
UPDATE project_assignments SET active_status = FALSE, start_date = '2023-01-01', end_date = '2023-03-01' WHERE assignment_id = 5;

UPDATE departments SET internal_code = 'ENG01', building_number = 101 WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR01', building_number = 102 WHERE dept_id = 2;
UPDATE departments SET internal_code = 'SAL01', building_number = 103 WHERE dept_id = 3;
UPDATE departments SET internal_code = 'MKT01', building_number = 104 WHERE dept_id = 4;
UPDATE departments SET internal_code = 'OPS01', building_number = 105 WHERE dept_id = 5;

UPDATE employees SET skill_level = 5, birth_date = '1990-05-15', address = '123 Main St' WHERE emp_id = 1;
UPDATE employees SET skill_level = 4, birth_date = '1988-08-20', address = '456 Oak Ave' WHERE emp_id = 2;
UPDATE employees SET skill_level = 3, birth_date = '1995-12-01', address = '789 Pine Ln' WHERE emp_id = 3;
UPDATE employees SET skill_level = 4, birth_date = '1992-03-10', address = '101 Elm St' WHERE emp_id = 4;
UPDATE employees SET skill_level = 2, birth_date = '1998-11-25', address = '202 Maple Dr' WHERE emp_id = 5;