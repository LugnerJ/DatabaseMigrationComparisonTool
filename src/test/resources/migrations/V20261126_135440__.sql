DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_admin;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact VARCHAR(255),
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'todo',
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE time_entries (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    work_date DATE NOT NULL,
    hours_worked NUMERIC(5, 2) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    start_date DATE NOT NULL,
    end_date DATE,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON time_entries TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;

GRANT SELECT ON departments TO app_user;
GRANT SELECT ON employees TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON tasks TO app_user;
GRANT SELECT ON time_entries TO app_user;
GRANT SELECT, INSERT ON project_assignments TO app_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE time_entries ADD COLUMN is_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary_lead BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, code, budget, description) VALUES ('Engineering', 'ENG', 500000.00, 'Software and hardware development');
INSERT INTO departments (name, code, budget, description) VALUES ('Marketing', 'MKT', 200000.00, 'Public relations and advertising');
INSERT INTO departments (name, code, budget, description) VALUES ('Human Resources', 'HR', 100000.00, 'Talent acquisition and management');
INSERT INTO departments (name, code, budget, description) VALUES ('Finance', 'FIN', 300000.00, 'Payroll and accounting');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@example.com', '2020-01-15', 85000.00, 1, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Bob', 'Johnson', 'bob@example.com', '2021-03-22', 72000.00, 1, 'DevOps Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Charlie', 'Brown', 'charlie@example.com', '2019-06-10', 65000.00, 2, 'Marketing Analyst');

INSERT INTO projects (name, start_date, department_id, status, budget_allocated) VALUES ('Cloud Migration', '2023-01-01', 1, 'active', 150000.00);
INSERT INTO projects (name, start_date, department_id, status, budget_allocated) VALUES ('Rebrand 2024', '2023-05-15', 2, 'planned', 80000.00);

INSERT INTO tasks (project_id, title, status, assigned_to, severity) VALUES (1, 'Architecture Review', 'in-progress', 1, 'high');
INSERT INTO tasks (project_id, title, status, assigned_to, severity) VALUES (1, 'Database Schema update', 'todo', 2, 'medium');

INSERT INTO time_entries (task_id, employee_id, work_date, hours_worked, description) VALUES (1, 1, '2023-10-01', 8.0, 'Initial design session');
INSERT INTO time_entries (task_id, employee_id, work_date, hours_worked, description) VALUES (2, 2, '2023-10-02', 4.5, 'Refactoring tables');

INSERT INTO project_assignments (project_id, employee_id, role_description, start_date, is_primary_lead) VALUES (1, 1, 'Tech Lead', '2023-01-01', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, start_date, is_primary_lead) VALUES (1, 2, 'Engineer', '2023-01-01', FALSE);

UPDATE projects SET status = 'completed' WHERE id = 1;
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE departments SET budget = budget + 10000.00 WHERE code = 'ENG';
UPDATE tasks SET status = 'done' WHERE project_id = 1 AND status = 'in-progress';
UPDATE time_entries SET is_approved = TRUE WHERE work_date < CURRENT_DATE;
UPDATE projects SET region = 'EMEA' WHERE status = 'active';
UPDATE employees SET notes = 'Senior Personnel' WHERE job_title LIKE '%Lead%';
UPDATE departments SET is_active = FALSE WHERE name = 'Legacy Systems';
UPDATE tasks SET severity = 'critical' WHERE title = 'Architecture Review';
UPDATE projects SET end_date = CURRENT_DATE WHERE name = 'Cloud Migration';