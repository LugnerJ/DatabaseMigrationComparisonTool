DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_assets;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS admin_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS dev_user;

CREATE ROLE admin_role;
CREATE ROLE analyst_role;
CREATE ROLE dev_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE department_assets (
    asset_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    asset_name VARCHAR(200),
    acquisition_date DATE,
    value NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    budget NUMERIC(15, 2)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

GRANT SELECT, INSERT, UPDATE ON employees TO admin_role;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO admin_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON department_assets TO analyst_role;
GRANT SELECT, INSERT ON projects TO dev_user;
GRANT SELECT, INSERT ON project_tasks TO dev_user;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 82000.00);
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (dept_name, location) VALUES ('Human Resources', 'Building B');
INSERT INTO projects (project_name, budget) VALUES ('Cloud Migration', 500000.00);
INSERT INTO projects (project_name, budget) VALUES ('Data Warehouse', 750000.00);

INSERT INTO employee_profiles (employee_id, bio, skills) VALUES (1, 'Senior Backend Developer', ARRAY['Java', 'SQL', 'Python']);
INSERT INTO employee_profiles (employee_id, bio, skills) VALUES (2, 'HR Manager', ARRAY['Communication', 'Legal']);

INSERT INTO department_assets (dept_id, asset_name, value) VALUES (1, 'Server Rack 01', 15000.00);
INSERT INTO department_assets (dept_id, asset_name, value) VALUES (1, 'Workstation High-End', 2500.00);
INSERT INTO department_assets (dept_id, asset_name, value) VALUES (2, 'Office Printer', 800.00);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Coordinator');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Setup DB', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Code API', 2, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Clean Data', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Verify Schema', 3, 2);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension INTEGER;
ALTER TABLE department_assets ADD COLUMN maintenance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE employee_profiles ADD COLUMN office_building VARCHAR(50);

INSERT INTO employees (first_name, last_name, email, salary, middle_name) VALUES ('Alice', 'Brown', 'alice.b@example.com', 95000.00, 'Marie');
INSERT INTO employees (first_name, last_name, email, salary, middle_name) VALUES ('Bob', 'Wilson', 'bob.w@example.com', 65000.00, 'Lee');

INSERT INTO departments (dept_name, location, phone_extension) VALUES ('Sales', 'Building C', 4001);
INSERT INTO departments (dept_name, location, phone_extension) VALUES ('Marketing', 'Building C', 4002);

INSERT INTO projects (project_name, budget, status) VALUES ('Q4 Sales Campaign', 20000.00, 'Planning');
INSERT INTO projects (project_name, budget, status) VALUES ('Brand Refresh', 35000.00, 'Active');

INSERT INTO department_assets (dept_id, asset_name, value, maintenance_status) VALUES (3, 'Laptop Pro', 1200.00, 'Good');
INSERT INTO department_assets (dept_id, asset_name, value, maintenance_status) VALUES (4, 'Camera System', 5000.00, 'Good');

INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (3, 'Plan Social Media', 1, '2023-12-01');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (4, 'Design Logo', 2, '2023-11-15');

ALTER TABLE employees RENAME COLUMN emergency_contact TO contact_number;
ALTER TABLE departments RENAME COLUMN dept_name TO department_name;
ALTER TABLE projects RENAME COLUMN budget TO allocated_budget;
ALTER TABLE project_tasks RENAME COLUMN task_name TO task_description;