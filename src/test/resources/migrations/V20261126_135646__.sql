DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS auditor_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    emergency_contact VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO analyst_user;
GRANT SELECT ON departments, employees, projects, project_tasks, employee_details, project_assignments TO auditor_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2023-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2023-02-20', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Alice', 'Johnson', 'alice.j@example.com', '2023-03-10', 2);

INSERT INTO employee_details (employee_id, address_line1, city, zip_code, emergency_contact) VALUES (1, '123 Maple St', 'New York', '10001', 'Mary Doe');
INSERT INTO employee_details (employee_id, address_line1, city, zip_code, emergency_contact) VALUES (2, '456 Oak Ave', 'Jersey City', '07302', 'Bob Smith');

INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Database Migration', '2024-01-01', '2024-06-30', 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Cloud Infrastructure', '2024-02-01', '2024-12-31', 'Planning');

INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Initial Schema Design', 1, 40);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Data Migration Scripting', 2, 80);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Networking Setup', 1, 120);

INSERT INTO project_assignments (employee_id, task_id) VALUES (1, 1);
INSERT INTO project_assignments (employee_id, task_id) VALUES (2, 2);
INSERT INTO project_assignments (employee_id, task_id) VALUES (1, 3);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE employee_details ADD COLUMN country VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;

UPDATE departments SET internal_code = 'ENG' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'MKT' WHERE name = 'Marketing';

UPDATE employees SET middle_name = 'Middle' WHERE employee_id IN (1, 2, 3);
UPDATE projects SET sponsor = 'CTO Office' WHERE project_name = 'Database Migration';
UPDATE projects SET sponsor = 'IT Ops' WHERE project_name = 'Cloud Infrastructure';

UPDATE project_tasks SET due_date = '2024-03-31' WHERE task_id = 1;
UPDATE project_tasks SET due_date = '2024-06-01' WHERE task_id = 2;
UPDATE project_tasks SET due_date = '2024-05-15' WHERE task_id = 3;

UPDATE employee_details SET country = 'USA' WHERE detail_id IN (1, 2);
UPDATE project_assignments SET role_description = 'Lead Developer' WHERE assignment_id = 1;
UPDATE project_assignments SET role_description = 'QA Engineer' WHERE assignment_id = 2;
UPDATE project_assignments SET role_description = 'DevOps Engineer' WHERE assignment_id = 3;

ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN active BOOLEAN DEFAULT TRUE;

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_logs (table_name, action_type) VALUES ('departments', 'INSERT');
INSERT INTO audit_logs (table_name, action_type) VALUES ('employees', 'INSERT');
INSERT INTO audit_logs (table_name, action_type) VALUES ('projects', 'INSERT');

GRANT SELECT ON audit_logs TO auditor_user;

ALTER TABLE departments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;

ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(20);
UPDATE project_tasks SET complexity_level = 'High' WHERE priority = 1;
UPDATE project_tasks SET complexity_level = 'Medium' WHERE priority = 2;