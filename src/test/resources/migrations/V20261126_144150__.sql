DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_employee_id INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    due_date DATE,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Research', 450000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2019-11-05', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 3, '2022-06-10', 65000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 4, '2018-02-28', 95000);

INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-01-01', '2023-12-31', 150000, 'Active');
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status) VALUES ('AI Assistant', 'Develop generative AI chatbot', '2023-06-01', '2024-06-01', 200000, 'Planning');
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status) VALUES ('SEO Audit', 'Review website search rankings', '2023-09-01', '2023-11-01', 20000, 'Completed');
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status) VALUES ('Internal Portal', 'Redesign employee intranet', '2023-04-01', '2023-09-30', 50000, 'In Progress');
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status) VALUES ('Global Expansion', 'Set up offices in EU', '2024-01-01', '2025-01-01', 500000, 'Proposed');

INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, priority) VALUES (1, 1, 'Database Schema Design', '2023-02-15', 1);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, priority) VALUES (1, 2, 'Network Config', '2023-03-01', 2);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, priority) VALUES (2, 2, 'Model Training', '2023-08-15', 1);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, priority) VALUES (3, 3, 'Analytics Report', '2023-10-01', 3);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, priority) VALUES (4, 4, 'Policy Update', '2023-07-20', 2);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(20);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, middle_name, emergency_contact) VALUES ('David', 'Miller', 'david.m@corp.com', 5, '2023-05-10', 110000, 'James', '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, middle_name, emergency_contact) VALUES ('Eve', 'Jones', 'eve.j@corp.com', 5, '2023-06-15', 105000, 'Ann', '555-0102');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, middle_name, emergency_contact) VALUES ('Frank', 'Wilson', 'frank.w@corp.com', 1, '2023-07-01', 98000, 'Lee', '555-0103');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, middle_name, emergency_contact) VALUES ('Grace', 'Taylor', 'grace.t@corp.com', 2, '2023-08-01', 75000, 'Marie', '555-0104');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, middle_name, emergency_contact) VALUES ('Henry', 'Anderson', 'henry.a@corp.com', 3, '2023-09-01', 68000, 'Paul', '555-0105');

INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status, manager_id, priority_level) VALUES ('Quantum Research', 'Future tech study', '2024-01-01', '2026-01-01', 1000000, 'Research', 6, 1);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status, manager_id, priority_level) VALUES ('Bio Engineering', 'Lab setup', '2024-02-01', '2025-02-01', 800000, 'Research', 7, 1);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status, manager_id, priority_level) VALUES ('Legacy Cleanup', 'Refactor code', '2024-03-01', '2024-06-01', 50000, 'Development', 8, 3);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status, manager_id, priority_level) VALUES ('SEO Refresh', 'Update keywords', '2024-03-15', '2024-04-15', 15000, 'Marketing', 9, 2);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status, manager_id, priority_level) VALUES ('HR Automation', 'Automate payroll', '2024-04-01', '2024-08-01', 40000, 'Internal', 10, 2);

UPDATE departments SET phone_extension = '1001' WHERE name = 'Engineering';
UPDATE departments SET phone_extension = '1002' WHERE name = 'Marketing';
UPDATE departments SET phone_extension = '1003' WHERE name = 'Human Resources';
UPDATE departments SET phone_extension = '1004' WHERE name = 'Finance';
UPDATE departments SET phone_extension = '1005' WHERE name = 'Research';

INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, priority, completed) VALUES (6, 6, 'Feasibility Report', '2024-02-01', 1, FALSE);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, priority, completed) VALUES (6, 7, 'Environment Prep', '2024-03-01', 1, FALSE);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, priority, completed) VALUES (7, 6, 'Equipment Order', '2024-03-15', 2, FALSE);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, priority, completed) VALUES (8, 8, 'Bug Triage', '2024-04-01', 3, TRUE);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, priority, completed) VALUES (9, 9, 'Target Analysis', '2024-04-20', 2, FALSE);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, priority, completed) VALUES (10, 10, 'Workflow Audit', '2024-05-01', 1, FALSE);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, priority, completed) VALUES (10, 5, 'Data Migration', '2024-05-15', 2, FALSE);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, priority, completed) VALUES (6, 7, 'Resource Allocation', '2024-06-01', 3, FALSE);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, priority, completed) VALUES (7, 6, 'Supply Chain Review', '2024-06-15', 1, FALSE);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, priority, completed) VALUES (9, 9, 'Campaign Launch', '2024-07-01', 1, FALSE);