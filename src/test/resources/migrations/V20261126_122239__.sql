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
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'London', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Tokyo', 250000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Berlin', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Paris', 400000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00, 'ENG');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Bob', 'Johnson', 'bob@company.com', 75000.00, 'HR');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Charlie', 'Brown', 'charlie@company.com', 95000.00, 'MKT');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('David', 'Davis', 'david@company.com', 65000.00, 'FIN');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Eve', 'Evans', 'eve@company.com', 55000.00, 'SLS');

INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Apollo', '2024-01-01', '2024-12-31', 'active', 1);
INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Zeus', '2024-03-01', '2025-03-01', 'planned', 3);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 4, 'Consultant');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 5, 'Contributor');

INSERT INTO project_tasks (project_id, task_description, priority, due_date) VALUES (1, 'Initial Setup', 1, '2024-02-01');
INSERT INTO project_tasks (project_id, task_description, priority, due_date) VALUES (1, 'Database Schema', 2, '2024-03-01');
INSERT INTO project_tasks (project_id, task_description, priority, due_date) VALUES (2, 'Market Research', 1, '2024-04-01');

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN hours_worked INTEGER DEFAULT 0;

ALTER TABLE employees ALTER COLUMN first_name TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(255);
ALTER TABLE project_tasks ALTER COLUMN task_description TYPE TEXT;
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(150);
ALTER TABLE project_members ALTER COLUMN role TYPE VARCHAR(100);

UPDATE employees SET salary = salary * 1.05 WHERE is_active = TRUE;
UPDATE projects SET status = 'completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET is_completed = TRUE WHERE priority = 1 AND due_date < CURRENT_DATE;
UPDATE departments SET budget = budget + 10000 WHERE location = 'New York';
UPDATE project_members SET hours_worked = 40 WHERE role = 'Lead';

COMMENT ON TABLE employees IS 'Core employee data';
COMMENT ON TABLE projects IS 'Active and planned company projects';
COMMENT ON TABLE departments IS 'Department organizational structure';
COMMENT ON COLUMN employees.salary IS 'Current annual salary in USD';
COMMENT ON COLUMN projects.status IS 'Current lifecycle phase of project';

ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;

UPDATE employees SET personal_phone = '555-0101' WHERE employee_id = 1;
UPDATE departments SET established_date = '2020-01-01' WHERE dept_id = 1;
UPDATE projects SET category = 'Infrastructure' WHERE project_id = 1;
UPDATE project_tasks SET assignee_id = 1 WHERE task_id = 1;
UPDATE project_members SET is_primary = TRUE WHERE member_id = 1;