DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level SMALLINT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Sales', 'Building C', 300000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 1, 92000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (3, 'Alice', 'Johnson', 'alice.j@corp.com', '2021-03-10', 2, 70000);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (2, 'System Security Audit', '2023-06-01', '2023-09-01', 'PLANNED', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (3, 'Employee Portal', '2023-08-15', '2024-02-01', 'NOT_STARTED', 3);

INSERT INTO tasks (task_id, project_id, description, due_date, assigned_to, estimated_hours) VALUES (1, 1, 'Schema Design', '2023-02-01', 1, 40);
INSERT INTO tasks (task_id, project_id, description, due_date, assigned_to, estimated_hours) VALUES (2, 1, 'Data Migration Scripts', '2023-03-01', 2, 80);
INSERT INTO tasks (task_id, project_id, description, due_date, assigned_to, estimated_hours) VALUES (3, 2, 'Identify Vulnerabilities', '2023-07-01', 1, 60);
INSERT INTO tasks (task_id, project_id, description, due_date, assigned_to, estimated_hours) VALUES (4, 3, 'Requirement Gathering', '2023-09-01', 3, 20);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1, 1, 1, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (2, 1, 2, 'Developer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (3, 2, 1, 'Security Consultant');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (4, 3, 3, 'Project Coordinator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(15);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN performance_score INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN bugdet_allocation NUMERIC(15, 2);