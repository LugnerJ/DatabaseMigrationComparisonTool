DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building D', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building E', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 85000, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22', 92000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Brown', 'bob.brown@company.com', 2, '2019-06-10', 70000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'White', 'alice.white@company.com', 3, '2022-09-01', 65000, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Black', 'charlie.black@company.com', 5, '2018-11-12', 95000, 'Financial Analyst');

INSERT INTO projects (project_name, start_date, end_date, status, department_id, priority_level) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, status, department_id, priority_level) VALUES ('Brand Refresh', '2023-02-01', '2023-08-01', 'Planning', 2, 2);
INSERT INTO projects (project_name, start_date, end_date, status, department_id, priority_level) VALUES ('Q3 Sales Push', '2023-07-01', '2023-09-30', 'Active', 3, 3);
INSERT INTO projects (project_name, start_date, end_date, status, department_id, priority_level) VALUES ('Employee Portal', '2023-04-01', '2024-01-01', 'Planning', 1, 2);
INSERT INTO projects (project_name, start_date, end_date, status, department_id, priority_level) VALUES ('Audit 2023', '2023-01-01', '2023-12-31', 'Ongoing', 5, 1);

INSERT INTO tasks (project_id, assigned_to, title, description, due_date, status) VALUES (1, 1, 'Refactor Auth', 'Rewrite authentication module', '2023-05-01', 'Completed');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, status) VALUES (1, 2, 'Infrastructure Setup', 'Configure AWS environment', '2023-06-01', 'In Progress');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, status) VALUES (2, 3, 'Design Logos', 'Create new company assets', '2023-07-15', 'Pending');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, status) VALUES (3, 4, 'Lead Generation', 'Contact potential clients', '2023-08-30', 'Pending');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, status) VALUES (5, 5, 'Tax Filing', 'Gather documents for tax', '2023-10-01', 'Ongoing');

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Developer', 400);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Architect', 350);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 3, 'Designer', 200);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (3, 4, 'Account Executive', 500);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (5, 5, 'Auditor', 250);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'New';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;

INSERT INTO departments (name, location, budget) VALUES ('IT Support', 'Building F', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Logistics', 'Building G', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Building H', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('R&D', 'Building I', 600000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building J', 300000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('David', 'Green', 'd.green@company.com', 6, '2021-01-01', 55000, 'Support Technician');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Eve', 'Blue', 'e.blue@company.com', 7, '2022-02-02', 60000, 'Logistics Coord');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Frank', 'Yellow', 'f.yellow@company.com', 8, '2020-05-05', 110000, 'Corporate Counsel');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Grace', 'Orange', 'g.orange@company.com', 9, '2023-01-01', 120000, 'Research Lead');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Hank', 'Purple', 'h.purple@company.com', 10, '2019-09-09', 80000, 'Ops Manager');

INSERT INTO projects (project_name, start_date, end_date, status, department_id, priority_level) VALUES ('Upgrade PCs', '2023-06-01', '2023-12-01', 'Ongoing', 6, 4);
INSERT INTO projects (project_name, start_date, end_date, status, department_id, priority_level) VALUES ('Warehouse Inventory', '2023-07-01', '2023-09-01', 'Planning', 7, 3);
INSERT INTO projects (project_name, start_date, end_date, status, department_id, priority_level) VALUES ('Compliance Review', '2023-01-01', '2023-12-31', 'Ongoing', 8, 2);
INSERT INTO projects (project_name, start_date, end_date, status, department_id, priority_level) VALUES ('New Product Dev', '2023-01-01', '2025-01-01', 'Active', 9, 1);
INSERT INTO projects (project_name, start_date, end_date, status, department_id, priority_level) VALUES ('Office Expansion', '2023-08-01', '2024-01-01', 'Planning', 10, 3);

INSERT INTO tasks (project_id, assigned_to, title, description, due_date, status) VALUES (6, 6, 'Install OS', 'Update to latest OS', '2023-08-01', 'In Progress');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, status) VALUES (7, 7, 'Tag Items', 'RFID tagging', '2023-08-15', 'Pending');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, status) VALUES (8, 8, 'Review Bylaws', 'Document compliance', '2023-09-01', 'In Progress');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, status) VALUES (9, 9, 'Prototype A', 'Build initial prototype', '2023-10-01', 'In Progress');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, status) VALUES (10, 10, 'Floorplan', 'Design new office layout', '2023-11-01', 'Pending');

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (6, 6, 'IT Tech', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (7, 7, 'Coordinator', 150);
INSERT INTO projects (project_name, start_date, end_date, status, department_id, priority_level) VALUES ('Cleanup', '2023-01-01', '2023-12-31', 'Done', 10, 5);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, status) VALUES (11, 10, 'Purge', 'Clear files', '2023-12-31', 'Done');
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (11, 10, 'Manager', 50);
UPDATE departments SET budget = 600000.00 WHERE name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET priority_level = 1 WHERE status = 'Active';
UPDATE tasks SET status = 'Completed' WHERE due_date < '2023-07-01';
UPDATE project_assignments SET hours_allocated = hours_allocated + 10 WHERE hours_allocated < 100;
COMMIT;