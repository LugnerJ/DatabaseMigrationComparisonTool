DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    department_id INTEGER
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 85000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 75000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_employee_id, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, is_completed) VALUES (1001, 1, 'Infrastructure Setup', 102, '2023-03-31', 1, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, is_completed) VALUES (1002, 1, 'Database Migration', 101, '2023-06-30', 1, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, is_completed) VALUES (1003, 1, 'Security Review', 102, '2023-09-30', 2, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, is_completed) VALUES (1004, 1, 'Performance Tuning', 101, '2023-11-30', 3, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, is_completed) VALUES (1005, 1, 'Final UAT', 102, '2023-12-15', 1, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, is_completed) VALUES (1006, 1, 'Documentation', 101, '2023-12-25', 4, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, is_completed) VALUES (1007, 1, 'Release', 101, '2023-12-30', 1, FALSE);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;