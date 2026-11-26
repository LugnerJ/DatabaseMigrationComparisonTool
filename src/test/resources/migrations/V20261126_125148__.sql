DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'London', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Tokyo', 300000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) 
VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 95000.00, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1, 88000.00, 'Software Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) 
VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2019-11-05', 2, 75000.00, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) 
VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', '2022-07-10', 3, 70000.00, 'Marketing Specialist');

INSERT INTO projects (name, start_date, department_id, status, priority) 
VALUES ('Database Migration', '2023-01-01', 1, 'in-progress', 5);
INSERT INTO projects (name, start_date, department_id, status, priority) 
VALUES ('Employee Onboarding', '2023-02-15', 2, 'planning', 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Project Coordinator');

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, status, estimated_hours) 
VALUES (1, 'Schema Design', 1, '2023-02-01', 'completed', 40);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, status, estimated_hours) 
VALUES (1, 'Data Validation', 2, '2023-02-10', 'in-progress', 80);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, status, estimated_hours) 
VALUES (2, 'Drafting Manual', 3, '2023-03-01', 'todo', 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE projects ADD COLUMN external_id UUID DEFAULT gen_random_uuid();
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);