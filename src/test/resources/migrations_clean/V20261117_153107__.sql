DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE department_budgets (
    budget_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    fiscal_year INTEGER NOT NULL,
    allocated_amount NUMERIC(15, 2),
    spent_amount NUMERIC(15, 2),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    category VARCHAR(100),
    tags TEXT[],
    internal_reference_code VARCHAR(50)
);

CREATE TABLE employee_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_budgets TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_metadata TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_assignments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON department_budgets TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_metadata TO auditor_user;
GRANT SELECT ON employee_assignments TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;

INSERT INTO departments (department_name, office_location, budget_limit) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_limit) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22');
INSERT INTO projects (project_name, start_date, end_date, priority_level, status) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (1, 'Schema Design', 'Define table structures and relations', 1);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (1, 'User Setup', 'Configure roles and permissions', 2);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (1, 'Data Migration', 'Perform initial ETL load', 1);
INSERT INTO department_budgets (department_id, fiscal_year, allocated_amount, spent_amount) VALUES (1, 2023, 500000.00, 150000.00);
INSERT INTO department_budgets (department_id, fiscal_year, allocated_amount, spent_amount) VALUES (2, 2023, 100000.00, 20000.00);
INSERT INTO project_metadata (project_id, category, tags, internal_reference_code) VALUES (1, 'Infrastructure', ARRAY['sql', 'migration', 'pg16'], 'DB-2023-001');

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN mobile_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_metadata ADD COLUMN review_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE department_budgets ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimation_hours INTEGER;
ALTER TABLE department_budgets ADD COLUMN manager_name VARCHAR(100);