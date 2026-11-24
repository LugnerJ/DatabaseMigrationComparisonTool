DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user;
DROP USER IF EXISTS report_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    level INTEGER,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(id),
    last_modified TIMESTAMP
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP,
    complexity_score INTEGER,
    notes TEXT
);
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;
GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON project_members TO report_user;
GRANT SELECT ON project_tasks TO report_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000, 'Berlin');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status, level) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-10', 95000, 1, 'active', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status, level) VALUES ('Bob', 'Johnson', 'bob@company.com', '2019-05-15', 85000, 1, 'active', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status, level) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-02-20', 70000, 2, 'active', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status, level) VALUES ('Diana', 'Prince', 'diana@company.com', '2018-11-01', 110000, 4, 'active', 4);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status, level) VALUES ('Edward', 'Norton', 'edward@company.com', '2022-03-12', 65000, 3, 'active', 1);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status, priority, owner_id) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', '2023-12-31', 50000, 'in-progress', 1, 1);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status, priority, owner_id) VALUES ('Global Marketing', 'Brand awareness campaign', '2023-03-01', '2023-09-01', 25000, 'planned', 2, 3);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status, priority, owner_id) VALUES ('HR Portal', 'New employee self-service', '2023-04-15', '2023-10-15', 15000, 'in-progress', 3, 5);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status, priority, owner_id) VALUES ('Financial Audit', 'Annual audit prep', '2023-06-01', '2023-08-01', 10000, 'active', 1, 4);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status, priority, owner_id) VALUES ('Office Renovation', 'Redesign workspace', '2023-07-01', '2023-12-01', 100000, 'planned', 5, 2);
INSERT INTO project_members (project_id, employee_id, role, joined_date, is_lead) VALUES (1, 1, 'Manager', '2023-01-01', TRUE);
INSERT INTO project_members (project_id, employee_id, role, joined_date, is_lead) VALUES (1, 2, 'Developer', '2023-01-10', FALSE);
INSERT INTO project_members (project_id, employee_id, role, joined_date, is_lead) VALUES (2, 3, 'Lead', '2023-03-01', TRUE);
INSERT INTO project_members (project_id, employee_id, role, joined_date, is_lead) VALUES (3, 5, 'Analyst', '2023-04-15', TRUE);
INSERT INTO project_members (project_id, employee_id, role, joined_date, is_lead) VALUES (4, 4, 'Accountant', '2023-06-01', TRUE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, complexity_score) VALUES (1, 'Inventory Hardware', 1, '2023-02-01', TRUE, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, complexity_score) VALUES (1, 'Setup Cloud Environment', 2, '2023-03-01', FALSE, 8);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, complexity_score) VALUES (2, 'Design Banners', 3, '2023-04-01', FALSE, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, complexity_score) VALUES (3, 'Define Requirements', 5, '2023-05-01', TRUE, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, complexity_score) VALUES (4, 'Compile Balance Sheets', 4, '2023-07-01', FALSE, 6);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
UPDATE employees SET middle_name = 'X' WHERE id = 1;
UPDATE employees SET middle_name = 'Y' WHERE id = 2;
UPDATE employees SET middle_name = 'Z' WHERE id = 3;
UPDATE employees SET middle_name = 'A' WHERE id = 4;
UPDATE employees SET middle_name = 'B' WHERE id = 5;
UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-01' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'HR-01' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'FIN-01' WHERE name = 'Finance';
UPDATE departments SET internal_code = 'OPS-01' WHERE name = 'Operations';
UPDATE projects SET region = 'NA' WHERE id = 1;
UPDATE projects SET region = 'EU' WHERE id = 2;
UPDATE projects SET region = 'NA' WHERE id = 3;
UPDATE projects SET region = 'APAC' WHERE id = 4;
UPDATE projects SET region = 'EU' WHERE id = 5;
UPDATE project_tasks SET priority_level = 'High' WHERE complexity_score > 7;
UPDATE project_tasks SET priority_level = 'Medium' WHERE complexity_score BETWEEN 4 AND 7;
UPDATE project_tasks SET priority_level = 'Low' WHERE complexity_score < 4;