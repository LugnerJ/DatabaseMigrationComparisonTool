DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS project_lead;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    salary INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    deadline TIMESTAMP
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_manager;

GRANT SELECT ON departments TO project_lead;
GRANT SELECT ON employees TO project_lead;
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_lead;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Support', 100000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, salary) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-10', 1, 'active', 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, salary) VALUES ('Bob', 'Jones', 'bob@company.com', '2019-05-15', 1, 'active', 90000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-03-22', 2, 'active', 60000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, salary) VALUES ('David', 'Davis', 'david@company.com', '2018-11-01', 3, 'active', 75000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, status, salary) VALUES ('Eve', 'Evans', 'eve@company.com', '2022-07-19', 4, 'active', 65000);

INSERT INTO projects (title, start_date, end_date, priority, owner_id) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (title, start_date, end_date, priority, owner_id) VALUES ('Beta', '2023-02-01', '2024-02-01', 2, 2);
INSERT INTO projects (title, start_date, end_date, priority, owner_id) VALUES ('Gamma', '2023-03-01', '2023-09-01', 3, 4);

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, deadline) VALUES (1, 'Design DB', 1, 40, '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, deadline) VALUES (1, 'Setup API', 2, 80, '2023-03-01');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, deadline) VALUES (2, 'Market Research', 5, 20, '2023-04-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planning';
ALTER TABLE project_tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);