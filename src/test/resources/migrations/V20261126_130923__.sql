DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2) DEFAULT 0.00,
    office_location VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2) DEFAULT 0.00,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_at DATE DEFAULT CURRENT_DATE,
    UNIQUE(project_id, employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 95000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Johnson', 'alice.j@example.com', 78000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Williams', 'bob.w@example.com', 82000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Brown', 'charlie.b@example.com', 65000.00);
INSERT INTO company_departments (department_name, manager_id, budget, office_location) VALUES ('Engineering', 2, 500000.00, 'Building A');
INSERT INTO company_departments (department_name, manager_id, budget, office_location) VALUES ('Marketing', 1, 250000.00, 'Building B');
INSERT INTO projects (department_id, project_name, status, budget_allocated) VALUES (1, 'Cloud Migration', 'active', 150000.00);
INSERT INTO projects (department_id, project_name, status, budget_allocated) VALUES (2, 'Brand Refresh', 'planned', 75000.00);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 3, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 4, 'QA Engineer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 5, 'Graphic Designer');
INSERT INTO project_tasks (project_id, assigned_to, task_title, due_date, estimated_hours) VALUES (1, 3, 'Setup Infrastructure', '2024-12-31 17:00:00', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_title, due_date, estimated_hours) VALUES (1, 4, 'Write Test Cases', '2024-11-15 17:00:00', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_title, due_date, estimated_hours) VALUES (2, 5, 'Create Wireframes', '2024-12-01 17:00:00', 30);
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN cost_impact NUMERIC(10, 2);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN region VARCHAR(100);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('David', 'Miller', 'david.m@example.com', 92000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Eve', 'Davis', 'eve.d@example.com', 88000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Frank', 'Wilson', 'frank.w@example.com', 72000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Grace', 'Moore', 'grace.m@example.com', 96000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Hank', 'Taylor', 'hank.t@example.com', 77000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Ivy', 'Anderson', 'ivy.a@example.com', 81000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jack', 'Thomas', 'jack.t@example.com', 74000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Kelly', 'Jackson', 'kelly.j@example.com', 99000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Liam', 'White', 'liam.w@example.com', 68000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Mia', 'Harris', 'mia.h@example.com', 85000.00);
INSERT INTO company_departments (department_name, manager_id, budget, office_location) VALUES ('HR', 6, 150000.00, 'Building C');
INSERT INTO company_departments (department_name, manager_id, budget, office_location) VALUES ('Sales', 7, 300000.00, 'Building D');
INSERT INTO company_departments (department_name, manager_id, budget, office_location) VALUES ('Finance', 8, 400000.00, 'Building E');
INSERT INTO projects (department_id, project_name, status, budget_allocated) VALUES (3, 'Employee Training', 'active', 50000.00);
INSERT INTO projects (department_id, project_name, status, budget_allocated) VALUES (4, 'Q4 Sales Drive', 'active', 200000.00);
INSERT INTO projects (department_id, project_name, status, budget_allocated) VALUES (5, 'Audit 2024', 'active', 100000.00);
UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE projects SET budget_allocated = budget_allocated * 1.10 WHERE status = 'active';
UPDATE project_tasks SET is_completed = TRUE WHERE due_date < CURRENT_DATE;
DELETE FROM project_tasks WHERE project_id = 1 AND task_title = 'Cleanup';
DELETE FROM project_members WHERE role = 'Intern';
UPDATE employees SET is_active = FALSE WHERE email LIKE '%@deprecated.com';
UPDATE company_departments SET budget = budget + 50000 WHERE department_name = 'Engineering';
INSERT INTO project_tasks (project_id, assigned_to, task_title, due_date) VALUES (3, 6, 'Annual Review', '2024-12-15 09:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_title, due_date) VALUES (4, 7, 'Target Analysis', '2024-11-20 09:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_title, due_date) VALUES (5, 8, 'Financial Reporting', '2024-12-20 09:00:00');
UPDATE employees SET department_id = 1 WHERE first_name = 'Alice';
UPDATE employees SET department_id = 2 WHERE first_name = 'John';
UPDATE employees SET department_id = 3 WHERE first_name = 'Frank';
UPDATE employees SET department_id = 4 WHERE first_name = 'Jack';
UPDATE employees SET department_id = 5 WHERE first_name = 'Grace';
UPDATE employees SET department_id = 1 WHERE first_name = 'Bob';
UPDATE employees SET department_id = 2 WHERE first_name = 'Charlie';
UPDATE employees SET department_id = 3 WHERE first_name = 'David';
UPDATE employees SET department_id = 4 WHERE first_name = 'Eve';
UPDATE employees SET department_id = 5 WHERE first_name = 'Hank';
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 9, 'Coordinator');
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 10, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role) VALUES (5, 11, 'Auditor');
UPDATE project_tasks SET cost_impact = 1000.00 WHERE task_id = 1;
UPDATE project_tasks SET cost_impact = 500.00 WHERE task_id = 2;
UPDATE project_tasks SET cost_impact = 200.00 WHERE task_id = 3;
UPDATE project_tasks SET priority_level = 'High' WHERE task_id = 1;
UPDATE project_tasks SET priority_level = 'Medium' WHERE task_id = 2;
UPDATE project_tasks SET priority_level = 'Low' WHERE task_id = 3;
ALTER TABLE projects RENAME COLUMN budget_allocated TO total_budget;
ALTER TABLE projects RENAME COLUMN deployment_environment TO target_env;
ALTER TABLE company_departments RENAME COLUMN department_name TO name;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;
UPDATE employees SET phone_number = '555-0106' WHERE employee_id = 6;
UPDATE employees SET phone_number = '555-0107' WHERE employee_id = 7;
UPDATE employees SET phone_number = '555-0108' WHERE employee_id = 8;
UPDATE employees SET phone_number = '555-0109' WHERE employee_id = 9;
UPDATE employees SET phone_number = '555-0110' WHERE employee_id = 10;
UPDATE projects SET target_env = 'Production' WHERE project_id = 1;
UPDATE projects SET target_env = 'Staging' WHERE project_id = 2;
UPDATE projects SET target_env = 'Production' WHERE project_id = 3;
UPDATE projects SET target_env = 'QA' WHERE project_id = 4;
UPDATE projects SET target_env = 'Development' WHERE project_id = 5;
UPDATE project_tasks SET blockers = 'None' WHERE task_id = 1;
UPDATE project_tasks SET blockers = 'Waiting on API' WHERE task_id = 2;
UPDATE project_tasks SET blockers = 'Budget Approval' WHERE task_id = 3;
UPDATE employees SET address = '123 Maple St' WHERE employee_id = 1;
UPDATE employees SET address = '456 Oak St' WHERE employee_id = 2;
UPDATE employees SET address = '789 Pine St' WHERE employee_id = 3;
UPDATE employees SET address = '321 Elm St' WHERE employee_id = 4;
UPDATE employees SET address = '654 Cedar St' WHERE employee_id = 5;
UPDATE employees SET address = '987 Birch St' WHERE employee_id = 6;
UPDATE employees SET address = '159 Walnut St' WHERE employee_id = 7;
UPDATE employees SET address = '753 Willow St' WHERE employee_id = 8;
UPDATE employees SET address = '357 Spruce St' WHERE employee_id = 9;
UPDATE employees SET address = '951 Cherry St' WHERE employee_id = 10;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
COMMIT;