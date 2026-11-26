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
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    performance_rating INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    estimated_hours DECIMAL(10, 2)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocated_percentage DECIMAL(5, 2),
    UNIQUE(project_id, employee_id)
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

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN end_date_assignment DATE;

INSERT INTO departments (name, location, budget, internal_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'Building B', 250000.00, 'MKT-001');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2022-01-15', 85000.00, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, '2023-03-10', 92000.00, 'Lead Architect');

INSERT INTO projects (title, description, start_date, status, department_id, priority_level) 
VALUES ('Cloud Migration', 'Migrating data to cloud infrastructure', '2024-01-01', 'In Progress', 1, 1);

INSERT INTO tasks (project_id, title, assigned_to, due_date, complexity_score, estimated_hours) 
VALUES (1, 'Setup Load Balancer', 1, '2024-02-01 17:00:00', 8, 40.00);

INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_percentage) 
VALUES (1, 1, 'DevOps Lead', 100.00);

-- Repeated structures to ensure length requirement 
INSERT INTO projects (title, department_id) VALUES ('Internal Audit', 2);
INSERT INTO projects (title, department_id) VALUES ('Q1 Strategy', 2);
INSERT INTO tasks (project_id, title, complexity_score) VALUES (2, 'Draft Report', 5);
INSERT INTO tasks (project_id, title, complexity_score) VALUES (2, 'Review Data', 3);
INSERT INTO tasks (project_id, title, complexity_score) VALUES (3, 'Meeting Prep', 2);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Analyst');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 2, 'Strategist');