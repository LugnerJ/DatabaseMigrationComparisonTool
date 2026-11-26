DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    status TEXT DEFAULT 'active'
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name TEXT NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON project_members TO report_user;
GRANT SELECT ON project_tasks TO report_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO employees (first_name, last_name, email, department_id, salary) 
VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 105000.00);
INSERT INTO projects (title, description, budget, department_id) 
VALUES ('Cloud Migration', 'Migrating legacy to cloud', 500000.00, 1);
INSERT INTO project_tasks (project_id, task_name, priority) 
VALUES (1, 'Initialize Infrastructure', 1);
INSERT INTO project_tasks (project_id, task_name, priority) 
VALUES (1, 'Deploy Kubernetes', 2);
INSERT INTO project_tasks (project_id, task_name, priority) 
VALUES (1, 'Configure Networking', 3);
INSERT INTO project_tasks (project_id, task_name, priority) 
VALUES (1, 'Database Migration', 1);
INSERT INTO project_tasks (project_id, task_name, priority) 
VALUES (1, 'Security Audit', 4);
INSERT INTO project_members (project_id, employee_id, role) 
VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) 
VALUES (1, 2, 'Senior Developer');
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN street_address TEXT;
ALTER TABLE employees ADD COLUMN city TEXT;
ALTER TABLE employees ADD COLUMN country TEXT;
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN budget_center TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status TEXT;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
INSERT INTO departments (name, code, budget_center, region) 
VALUES ('Marketing', 'MKT', 'MKT-001', 'EMEA');
INSERT INTO employees (first_name, last_name, email, department_id, salary) 
VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2, 75000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) 
VALUES ('Bob', 'White', 'bob.white@example.com', 3, 85000.00);
INSERT INTO projects (title, description, budget, department_id, complexity_level) 
VALUES ('Rebranding', 'Global corporate rebrand', 250000.00, 3, 5);
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET progress_percentage = 25 WHERE id = 1;
UPDATE project_tasks SET review_status = 'pending' WHERE project_id = 1;
COMMIT;