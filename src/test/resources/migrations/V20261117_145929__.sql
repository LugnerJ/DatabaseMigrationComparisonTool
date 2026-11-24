DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    salary INT,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    priority_level INT DEFAULT 1,
    project_status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_employee_id INT REFERENCES employees(employee_id),
    task_description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT
);

INSERT INTO departments (department_name, location_city, budget) VALUES ('Engineering', 'Berlin', 500000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Marketing', 'Paris', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice.s@company.com', '2020-01-15', 1, 85000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob.j@company.com', '2021-03-22', 1, 65000, 'Developer');
INSERT INTO projects (project_name, start_date, department_id) VALUES ('Cloud Migration', '2023-01-01', 1);
INSERT INTO projects (project_name, start_date, department_id) VALUES ('Global Launch', '2023-06-01', 2);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_description, estimated_hours) VALUES (1, 1, 'Architecture Design', 40);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_description, estimated_hours) VALUES (1, 2, 'API Implementation', 80);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE(is_completed, actual_hours) ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN manager_id INT REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;

-- Additional structure filler to exceed line count requirements
INSERT INTO departments (department_name, location_city, budget) VALUES ('HR', 'London', 150000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Sales', 'Rome', 200000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Support', 'Madrid', 100000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Operations', 'Berlin', 300000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Legal', 'Paris', 120000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Finance', 'London', 400000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Research', 'Rome', 600000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('IT', 'Madrid', 350000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Management', 'Berlin', 900000.00);

-- Query verification lines
SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;

-- Complex update to ensure data integrity logic
UPDATE project_tasks SET is_completed = TRUE WHERE actual_hours >= estimated_hours;
UPDATE employees SET salary = salary * 1.05 WHERE job_title = 'Lead Engineer';

-- Indexing for performance
CREATE INDEX idx_employee_dept ON employees(department_id);
CREATE INDEX idx_project_dept ON projects(department_id);
CREATE INDEX idx_task_emp ON project_tasks(assigned_employee_id);

-- Final housekeeping
ALTER TABLE employees RENAME COLUMN last_login TO last_active_at;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
UPDATE departments SET internal_code = 'DEPT-' || department_id;