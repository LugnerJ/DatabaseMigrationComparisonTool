DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_date DATE,
    role_in_project VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    completed_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated NUMERIC(5, 2),
    status VARCHAR(50)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON project_members TO employee_user;
GRANT SELECT ON project_tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 300000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Chicago', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, role_title) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000.00, 1, 'Senior Dev');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, role_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2019-05-20', 92000.00, 1, 'Tech Lead');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, role_title) VALUES (3, 'Alice', 'Johnson', 'alice.j@example.com', '2021-03-10', 70000.00, 2, 'Coordinator');

INSERT INTO projects (project_id, project_name, start_date, department_id, status) VALUES (101, 'Migration Alpha', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, department_id, status) VALUES (102, 'Brand Refresh', '2023-02-01', 2, 'Planned');

INSERT INTO project_tasks (task_id, project_id, task_name, description, priority) VALUES (1, 101, 'Database Schema Design', 'Design the new database schema for v2', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority) VALUES (2, 101, 'Api Integration', 'Connect internal services', 2);

INSERT INTO project_assignments (assignment_id, task_id, employee_id, hours_allocated, status) VALUES (1, 1, 1, 40.00, 'Assigned');
INSERT INTO project_assignments (assignment_id, task_id, employee_id, hours_allocated, status) VALUES (2, 1, 2, 20.00, 'Assigned');
INSERT INTO project_assignments (assignment_id, task_id, employee_id, hours_allocated, status) VALUES (3, 2, 1, 30.00, 'Assigned');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15, 2);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN location TYPE VARCHAR(500);
ALTER TABLE project_members ALTER COLUMN role_in_project TYPE VARCHAR(200);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(500);