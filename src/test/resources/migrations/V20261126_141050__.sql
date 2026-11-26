DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 200000.00, 'Building A');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 95000, 'Software Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', '2019-05-20', 105000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Alice', 'Brown', 'alice.brown@company.com', '2021-03-10', 80000, 'Marketing Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Bob', 'Wilson', 'bob.wilson@company.com', '2018-11-01', 75000, 'HR Manager');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 'Charlie', 'Davis', 'charlie.davis@company.com', '2022-02-15', 85000, 'Sales Rep');

INSERT INTO projects (department_id, title, description, start_date, end_date, priority_level) VALUES (1, 'Database Migration', 'Migrate legacy data to Postgres 16', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (department_id, title, description, start_date, end_date, priority_level) VALUES (2, 'New Campaign', 'Launch social media blitz', '2023-06-01', '2023-09-01', 2);
INSERT INTO projects (department_id, title, description, start_date, end_date, priority_level) VALUES (1, 'Cloud Infrastructure', 'Setup AWS migration', '2023-02-01', '2023-11-01', 1);

INSERT INTO tasks (project_id, task_name, status, estimated_hours, actual_hours) VALUES (1, 'Refactor schema', 'Completed', 40, 35);
INSERT INTO tasks (project_id, task_name, status, estimated_hours, actual_hours) VALUES (1, 'Data integrity tests', 'In Progress', 20, 5);
INSERT INTO tasks (project_id, task_name, status, estimated_hours, actual_hours) VALUES (2, 'Design graphics', 'Pending', 15, 0);
INSERT INTO tasks (project_id, task_name, status, estimated_hours, actual_hours) VALUES (3, 'Configure Terraform', 'Completed', 50, 48);

INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (1, 2, 'Architect');
INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (2, 3, 'Campaign Manager');
INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (3, 1, 'Cloud Engineer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'Planned';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN priority VARCHAR(20);

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE projects SET status = 'Active' WHERE project_id = 1;
UPDATE projects SET status = 'Active' WHERE project_id = 2;
UPDATE projects SET status = 'Planned' WHERE project_id = 3;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE department_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE department_id = 3;
UPDATE departments SET internal_code = 'SAL-04' WHERE department_id = 4;
UPDATE departments SET internal_code = 'FIN-05' WHERE department_id = 5;

UPDATE tasks SET priority = 'High' WHERE status = 'Completed';
UPDATE tasks SET priority = 'Medium' WHERE status = 'In Progress';
UPDATE tasks SET priority = 'Low' WHERE status = 'Pending';

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_tasks_status ON tasks(status);