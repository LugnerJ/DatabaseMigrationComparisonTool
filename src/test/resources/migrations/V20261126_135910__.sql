DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    role_type VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_role;
GRANT manager_role TO app_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Boston');
INSERT INTO departments (name, budget, location) VALUES ('Research', 400000, 'Seattle');

INSERT INTO employees (first_name, last_name, email, department_id, salary, role_type) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_type) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 105000, 'Architect');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_type) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 80000, 'Analyst');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_type) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 75000, 'Manager');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_type) VALUES ('Evan', 'Wright', 'evan@company.com', 4, 85000, 'Lead');

INSERT INTO projects (title, description, start_date, status, priority, budget_allocated) VALUES ('Cloud Migration', 'Move servers to AWS', '2024-01-01', 'In Progress', 1, 50000);
INSERT INTO projects (title, description, start_date, status, priority, budget_allocated) VALUES ('Q1 Campaign', 'Spring marketing', '2024-02-01', 'Planning', 2, 25000);
INSERT INTO projects (title, description, start_date, status, priority, budget_allocated) VALUES ('Employee Portal', 'New internal website', '2024-03-01', 'Open', 3, 15000);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup VPC', 1, '2024-02-15', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Database Migration', 2, '2024-03-01', 80);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Design Banners', 3, '2024-03-15', 20);

INSERT INTO project_assignments (project_id, employee_id, role_in_project, is_lead) VALUES (1, 1, 'Developer', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_in_project, is_lead) VALUES (1, 2, 'Architect', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_in_project, is_lead) VALUES (2, 3, 'Marketing Analyst', TRUE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER;

UPDATE projects SET client_name = 'TechCorp' WHERE id = 1;
UPDATE projects SET client_name = 'MarketFlow' WHERE id = 2;
UPDATE departments SET internal_code = 'ENG-01' WHERE id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE project_tasks SET priority_level = 1 WHERE id = 1;
UPDATE project_tasks SET priority_level = 2 WHERE id = 2;
UPDATE project_assignments SET workload_percentage = 50 WHERE id = 1;
UPDATE project_assignments SET workload_percentage = 100 WHERE id = 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_identity VARCHAR(100)
);

INSERT INTO audit_log (table_name, action_type, user_identity) VALUES ('projects', 'INSERT', 'system_admin');
INSERT INTO audit_log (table_name, action_type, user_identity) VALUES ('employees', 'INSERT', 'system_admin');
INSERT INTO audit_log (table_name, action_type, user_identity) VALUES ('departments', 'INSERT', 'system_admin');
INSERT INTO audit_log (table_name, action_type, user_identity) VALUES ('project_tasks', 'INSERT', 'system_admin');
INSERT INTO audit_log (table_name, action_type, user_identity) VALUES ('project_assignments', 'INSERT', 'system_admin');

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN workload_percentage SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;

VACUUM;