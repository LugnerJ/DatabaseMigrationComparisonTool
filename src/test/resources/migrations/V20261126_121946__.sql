DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INT,
    due_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_name, location_code) VALUES ('Engineering', 'NYC');
INSERT INTO departments (department_name, location_code) VALUES ('Marketing', 'SF');
INSERT INTO departments (department_name, location_code) VALUES ('Human Resources', 'CHI');
INSERT INTO departments (department_name, location_code) VALUES ('Finance', 'LON');
INSERT INTO departments (department_name, location_code) VALUES ('Research', 'BER');

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 92000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('David', 'Davis', 'david@company.com', 98000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Eve', 'Miller', 'eve@company.com', 65000.00);

INSERT INTO projects (project_name, budget, start_date, department_id) VALUES ('Alpha', 500000.00, '2023-01-01', 1);
INSERT INTO projects (project_name, budget, start_date, department_id) VALUES ('Beta', 750000.00, '2023-02-01', 1);
INSERT INTO projects (project_name, budget, start_date, department_id) VALUES ('Gamma', 300000.00, '2023-03-01', 2);
INSERT INTO projects (project_name, budget, start_date, department_id) VALUES ('Delta', 450000.00, '2023-04-01', 4);
INSERT INTO projects (project_name, budget, start_date, department_id) VALUES ('Epsilon', 120000.00, '2023-05-01', 5);

INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Requirement Gathering', 1, 'Completed');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'System Architecture', 2, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (2, 'Database Design', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (3, 'Campaign Setup', 3, 'Pending');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (4, 'Financial Audit', 1, 'Completed');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_id INT REFERENCES departments(department_id);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_employee_id INT REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE projects ADD COLUMN manager_id INT REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN assigned_employee_id INT REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN task_note TEXT;
ALTER TABLE project_members ADD COLUMN join_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_members ADD COLUMN leave_date DATE;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_level INT DEFAULT 1;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE departments ALTER COLUMN location_code SET DEFAULT 'HQ';
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';