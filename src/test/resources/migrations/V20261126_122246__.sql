DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS db_admin_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Design', 'San Francisco', 300000);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 90000, 1, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 85000, 1, 'Software Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', '2019-06-10', 95000, 2, 'Lead Designer');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, department_id) VALUES (501, 'Cloud Migration', '2023-01-01', '2024-01-01', 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, department_id) VALUES (502, 'Redesign UI', '2023-05-01', '2023-12-01', 'Planned', 2);

INSERT INTO tasks (task_id, project_id, title, priority, estimated_hours, actual_hours, description) VALUES (1001, 501, 'Setup Kubernetes', 1, 40, 35, 'Configure clusters');
INSERT INTO tasks (task_id, project_id, title, priority, estimated_hours, actual_hours, description) VALUES (1002, 501, 'Database Migration', 2, 60, NULL, 'Migrate PostgreSQL schemas');
INSERT INTO tasks (task_id, project_id, title, priority, estimated_hours, actual_hours, description) VALUES (1003, 502, 'Mockup Logo', 3, 20, 15, 'Vectorize branding');

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, assigned_date) VALUES (2001, 101, 501, 'Lead', '2023-01-05');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, assigned_date) VALUES (2002, 102, 501, 'Developer', '2023-01-05');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, assigned_date) VALUES (2003, 103, 502, 'Lead', '2023-05-05');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;