DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(50)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (1, 'Engineering', 'New York', 5000000);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (2, 'Marketing', 'London', 2000000);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (3, 'HR', 'Berlin', 1000000);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (101, 'Alice', 'Smith', 'alice.s@corp.com', '2020-01-15', 1, 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (102, 'Bob', 'Jones', 'bob.j@corp.com', '2021-03-22', 1, 88000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie.b@corp.com', '2019-07-10', 2, 75000);

INSERT INTO projects (project_id, project_name, start_date, department_id, priority_level) VALUES (501, 'Cloud Migration', '2023-05-01', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, department_id, priority_level) VALUES (502, 'Brand Refresh', '2023-06-15', 2, 2);

INSERT INTO project_members (member_id, project_id, employee_id, role_name, joined_date) VALUES (1, 501, 101, 'Lead Architect', '2023-05-01');
INSERT INTO project_members (member_id, project_id, employee_id, role_name, joined_date) VALUES (2, 501, 102, 'Developer', '2023-05-10');
INSERT INTO project_members (member_id, project_id, employee_id, role_name, joined_date) VALUES (3, 502, 103, 'Designer', '2023-06-15');

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, status) VALUES (1001, 501, 101, 'Setup Kubernetes Cluster', 40, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, status) VALUES (1002, 501, 102, 'Write API documentation', 20, 'Pending');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, status) VALUES (1003, 502, 103, 'Update Logo assets', 15, 'Completed');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18,2);
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;