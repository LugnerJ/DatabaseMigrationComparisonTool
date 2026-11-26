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
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary NUMERIC(12, 2),
    hire_date DATE,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    priority_level INTEGER,
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, location, budget, established_date) VALUES ('Engineering', 'Building A', 500000.00, '2020-01-15');
INSERT INTO departments (name, location, budget, established_date) VALUES ('Human Resources', 'Building B', 150000.00, '2021-03-22');
INSERT INTO departments (name, location, budget, established_date) VALUES ('Marketing', 'Building C', 250000.00, '2019-11-10');

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000.00, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000.00, 'Software Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000.00, 'HR Specialist');

INSERT INTO projects (project_name, start_date, budget_allocated, status) VALUES ('Cloud Migration', '2023-01-01', 100000.00, 'In Progress');
INSERT INTO projects (project_name, start_date, budget_allocated, status) VALUES ('Internal Portal', '2023-06-01', 50000.00, 'Planning');

INSERT INTO tasks (project_id, assigned_to, task_name, due_date, complexity_score) VALUES (1, 1, 'Architecture Design', '2023-02-01', 10);
INSERT INTO tasks (project_id, assigned_to, task_name, due_date, complexity_score) VALUES (1, 2, 'Database Setup', '2023-02-15', 8);
INSERT INTO tasks (project_id, assigned_to, task_name, due_date, complexity_score) VALUES (2, 2, 'UI Mockups', '2023-07-01', 5);

INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (1, 1, 'Lead Architect', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (1, 2, 'Developer', FALSE);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

UPDATE projects SET completion_percentage = 20 WHERE project_name = 'Cloud Migration';
UPDATE projects SET completion_percentage = 0 WHERE project_name = 'Internal Portal';
UPDATE employees SET seniority_level = 'Senior' WHERE salary > 90000;
UPDATE employees SET seniority_level = 'Mid' WHERE salary <= 90000;

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    query_text TEXT
);

INSERT INTO audit_logs (table_name, operation, query_text) VALUES ('employees', 'INSERT', 'Added initial staff');
INSERT INTO audit_logs (table_name, operation, query_text) VALUES ('projects', 'INSERT', 'Added initial projects');

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(255),
    updated_by VARCHAR(100)
);

INSERT INTO system_settings VALUES ('maintenance_mode', 'false', 'admin');
INSERT INTO system_settings VALUES ('max_connections', '100', 'admin');

CREATE TABLE feedback (
    feedback_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    score INTEGER,
    comment TEXT
);

INSERT INTO feedback (employee_id, score, comment) VALUES (1, 5, 'Great project');
INSERT INTO feedback (employee_id, score, comment) VALUES (2, 4, 'Good support');

ALTER TABLE projects ADD COLUMN owner_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);

UPDATE tasks SET priority_label = 'HIGH' WHERE complexity_score > 7;
UPDATE tasks SET priority_label = 'LOW' WHERE complexity_score <= 7;

CREATE TABLE vendor_contacts (
    vendor_id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(255),
    contact_email VARCHAR(255),
    contract_start DATE
);

INSERT INTO vendor_contacts (vendor_name, contact_email, contract_start) VALUES ('AWS', 'aws@provider.com', '2020-01-01');

CREATE TABLE equipment (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    purchase_date DATE
);

INSERT INTO equipment (asset_name, assigned_to, purchase_date) VALUES ('MacBook Pro', 1, '2022-01-01');
INSERT INTO equipment (asset_name, assigned_to, purchase_date) VALUES ('Monitor 27', 1, '2022-02-01');

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE
);

INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'MVP Launch', '2023-12-31');