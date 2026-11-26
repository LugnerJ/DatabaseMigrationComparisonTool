DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    description TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    last_maintained TIMESTAMP WITH TIME ZONE
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    priority INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated INTEGER,
    start_date DATE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2);
INSERT INTO projects (project_name, status, description) VALUES ('Cloud Migration', 'Active', 'Moving legacy infrastructure to the cloud');
INSERT INTO projects (project_name, status, description) VALUES ('Market Research', 'Planning', 'Analyzing consumer trends for 2025');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Project Manager');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Initial Audit', '2024-12-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Pilot Deployment', '2025-01-15');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (2, 'Data Collection', '2024-11-20');
INSERT INTO department_resources (department_id, resource_name, quantity) VALUES (1, 'Server Rack', 5);
INSERT INTO department_resources (department_id, resource_name, quantity) VALUES (2, 'Graphic Tablets', 10);
INSERT INTO employee_tasks (employee_id, task_description, priority) VALUES (1, 'Patch security vulnerabilities', 1);
INSERT INTO employee_tasks (employee_id, task_description, priority) VALUES (1, 'Review PRs', 2);
INSERT INTO employee_tasks (employee_id, task_description, priority) VALUES (2, 'Draft campaign strategy', 1);
INSERT INTO project_assignments (project_id, employee_id, hours_allocated, start_date) VALUES (1, 1, 40, '2024-10-01');
INSERT INTO project_assignments (project_id, employee_id, hours_allocated, start_date) VALUES (2, 2, 20, '2024-10-15');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE employee_tasks ADD COLUMN due_date DATE;
ALTER TABLE department_resources ADD COLUMN cost_per_unit NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN milestone_name SET NOT NULL;
ALTER TABLE department_resources ALTER COLUMN resource_name SET NOT NULL;
ALTER TABLE employees RENAME TO staff;
ALTER TABLE staff RENAME COLUMN first_name TO given_name;
ALTER TABLE staff RENAME COLUMN last_name TO family_name;
ALTER TABLE staff RENAME TO employees;
ALTER TABLE employees RENAME COLUMN given_name TO first_name;
ALTER TABLE employees RENAME COLUMN family_name TO last_name;