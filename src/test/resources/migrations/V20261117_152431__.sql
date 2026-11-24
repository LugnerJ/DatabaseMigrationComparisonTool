DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100),
    location_city VARCHAR(100),
    budget_allocation NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INT,
    completed_hours INT,
    priority_level SMALLINT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE(completed_hours) ON project_tasks TO developer_user;

INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00, 'Manager');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 70000.00, 'Developer');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 72000.00, 'Developer');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('David', 'Davis', 'david@company.com', 65000.00, 'Designer');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Eve', 'Wilson', 'eve@company.com', 80000.00, 'Analyst');

INSERT INTO departments (department_name, location_city, budget_allocation) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, location_city, budget_allocation) VALUES ('Design', 'San Francisco', 250000.00);
INSERT INTO departments (department_name, location_city, budget_allocation) VALUES ('Management', 'Chicago', 1000000.00);

INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Alpha Core', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Beta UI', '2023-02-15', '2023-11-20', 'In Progress', 1);

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 3, 'Support Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 4, 'UI Designer');

INSERT INTO project_tasks (project_id, task_name, estimated_hours, completed_hours, priority_level) VALUES (1, 'Initialize Database', 20, 20, 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, completed_hours, priority_level) VALUES (1, 'Setup API', 40, 35, 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, completed_hours, priority_level) VALUES (2, 'Draft Wireframes', 30, 10, 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, completed_hours, priority_level) VALUES (2, 'Asset Production', 50, 0, 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE projects SET priority_score = 10 WHERE project_id = 1;
UPDATE projects SET priority_score = 5 WHERE project_id = 2;

UPDATE departments SET internal_code = 'ENG01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'DES01' WHERE department_id = 2;
UPDATE departments SET internal_code = 'MAN01' WHERE department_id = 3;

UPDATE project_tasks SET due_date = '2023-06-01' WHERE task_id = 1;
UPDATE project_tasks SET due_date = '2023-07-01' WHERE task_id = 2;
UPDATE project_tasks SET due_date = '2023-08-01' WHERE task_id = 3;
UPDATE project_tasks SET due_date = '2023-09-01' WHERE task_id = 4;

UPDATE project_members SET is_lead = TRUE WHERE member_id = 1;
UPDATE project_members SET is_lead = FALSE WHERE member_id = 2;
UPDATE project_members SET is_lead = FALSE WHERE member_id = 3;

ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'General Staff';
ALTER TABLE project_tasks ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN location_city SET DEFAULT 'Remote';
ALTER TABLE project_members ALTER COLUMN assignment_date SET DEFAULT CURRENT_DATE;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Frank', 'Wright', 'frank@company.com', 55000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Grace', 'Hopper', 'grace@company.com', 95000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Henry', 'Ford', 'henry@company.com', 88000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Ivy', 'Chen', 'ivy@company.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jack', 'Ryan', 'jack@company.com', 68000.00);