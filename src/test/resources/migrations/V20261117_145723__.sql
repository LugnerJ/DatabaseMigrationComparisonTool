DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS viewer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE viewer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    status VARCHAR(20) DEFAULT 'active',
    phone_number VARCHAR(20),
    address_line1 VARCHAR(100),
    city VARCHAR(50),
    postal_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER DEFAULT 1,
    budget_allocated INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    tags TEXT[]
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    task_priority VARCHAR(20),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO viewer_role;
GRANT SELECT ON employees TO viewer_role;
GRANT SELECT ON projects TO viewer_role;
GRANT SELECT ON project_tasks TO viewer_role;
GRANT SELECT ON project_assignments TO viewer_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 150000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 300000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Austin', 250000);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Boston', 200000);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Williams', 'alice.w@corp.com', 3, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie.b@corp.com', 4, 75000);

INSERT INTO projects (project_name, description, budget_allocated, manager_id) VALUES ('Cloud Migration', 'Move servers to AWS', 100000, 1);
INSERT INTO projects (project_name, description, budget_allocated, manager_id) VALUES ('New Website', 'Launch new frontend', 50000, 2);
INSERT INTO projects (project_name, description, budget_allocated, manager_id) VALUES ('Audit 2024', 'Annual financial audit', 30000, 3);
INSERT INTO projects (project_name, description, budget_allocated, manager_id) VALUES ('Q3 Marketing', 'Social media campaign', 40000, 4);
INSERT INTO projects (project_name, description, budget_allocated, manager_id) VALUES ('Office Renovation', 'New desk layout', 20000, 1);

INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage) VALUES (1, 'Setup VPC', 1, 50);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage) VALUES (1, 'Database Migration', 2, 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage) VALUES (2, 'Design Mockups', 4, 80);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage) VALUES (3, 'Collect Invoices', 5, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage) VALUES (4, 'Ad Copy', 4, 10);

INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 40);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (2, 1, 'Developer', 30);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (4, 2, 'Designer', 20);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (5, 3, 'Analyst', 25);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (3, 4, 'Coordinator', 15);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER DEFAULT 1;