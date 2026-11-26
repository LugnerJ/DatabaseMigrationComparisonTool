DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    budget NUMERIC(15, 2)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    due_date DATE
);

CREATE TABLE project_metadata (
    meta_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_metadata TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN status VARCHAR(20);

ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);

ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);

ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN completion_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assigned_to INT;

INSERT INTO departments (department_id, department_name, location) VALUES (1, 'Engineering', 'New York');
INSERT INTO departments (department_id, department_name, location) VALUES (2, 'Marketing', 'San Francisco');
INSERT INTO departments (department_id, department_name, location) VALUES (3, 'Human Resources', 'London');
INSERT INTO departments (department_id, department_name, location) VALUES (4, 'Sales', 'Berlin');
INSERT INTO departments (department_id, department_name, location) VALUES (5, 'Legal', 'Tokyo');

INSERT INTO employees (employee_id, full_name, email, hire_date) VALUES (1, 'Alice Smith', 'alice@company.com', '2020-01-01');
INSERT INTO employees (employee_id, full_name, email, hire_date) VALUES (2, 'Bob Jones', 'bob@company.com', '2020-02-01');
INSERT INTO employees (employee_id, full_name, email, hire_date) VALUES (3, 'Charlie Day', 'charlie@company.com', '2020-03-01');
INSERT INTO employees (employee_id, full_name, email, hire_date) VALUES (4, 'Diana Prince', 'diana@company.com', '2020-04-01');
INSERT INTO employees (employee_id, full_name, email, hire_date) VALUES (5, 'Edward Norton', 'edward@company.com', '2020-05-01');

INSERT INTO projects (project_id, project_name, start_date, department_id) VALUES (101, 'Apollo', '2023-01-01', 1);
INSERT INTO projects (project_id, project_name, start_date, department_id) VALUES (102, 'Zeus', '2023-02-01', 2);
INSERT INTO projects (project_id, project_name, start_date, department_id) VALUES (103, 'Poseidon', '2023-03-01', 3);
INSERT INTO projects (project_id, project_name, start_date, department_id) VALUES (104, 'Hades', '2023-04-01', 4);
INSERT INTO projects (project_id, project_name, start_date, department_id) VALUES (105, 'Athena', '2023-05-01', 5);

INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (1, 101, 'Setup infrastructure');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (2, 101, 'Database migration');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (3, 102, 'Brand research');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (4, 103, 'Interview candidates');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (5, 105, 'Compliance review');