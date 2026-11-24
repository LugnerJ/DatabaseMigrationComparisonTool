DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS manager_user;

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    active_status BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INT REFERENCES company_departments(department_id),
    start_date DATE,
    end_date DATE,
    priority INT
);

CREATE TABLE project_members (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(255)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    assigned_to INT REFERENCES employees(employee_id),
    status_code INT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Admin', 'alice@company.com', '2020-01-01', 90000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Bob', 'Dev', 'bob@company.com', '2021-05-15', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Charlie', 'Manager', 'charlie@company.com', '2019-03-10', 95000.00);

INSERT INTO company_departments (department_id, department_name, location, budget, manager_id) VALUES (10, 'Engineering', 'Building A', 500000.00, 3);
INSERT INTO company_departments (department_id, department_name, location, budget, manager_id) VALUES (20, 'Research', 'Building B', 300000.00, 3);

INSERT INTO projects (project_id, project_name, department_id, start_date, end_date, priority) VALUES (100, 'Cloud Migration', 10, '2023-01-01', '2024-01-01', 1);
INSERT INTO projects (project_id, project_name, department_id, start_date, end_date, priority) VALUES (101, 'Data Analysis', 20, '2023-02-01', '2023-12-01', 2);

INSERT INTO project_members (assignment_id, project_id, employee_id, role_description) VALUES (1, 100, 2, 'Backend Developer');
INSERT INTO project_members (assignment_id, project_id, employee_id, role_description) VALUES (2, 101, 2, 'Data Engineer');

INSERT INTO project_tasks (task_id, project_id, task_name, due_date, assigned_to, status_code) VALUES (500, 100, 'Setup VPC', '2023-02-01', 2, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, assigned_to, status_code) VALUES (501, 100, 'Configure IAM', '2023-02-15', 2, 0);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, assigned_to, status_code) VALUES (502, 101, 'Clean Data', '2023-03-01', 2, 1);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN department_id INT REFERENCES company_departments(department_id);
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(6, 2);
ALTER TABLE projects ADD COLUMN project_lead INT REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN floor_number INT;
ALTER TABLE company_departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN status_code SET DEFAULT 0;