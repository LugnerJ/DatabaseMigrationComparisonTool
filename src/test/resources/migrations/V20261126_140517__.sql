DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building E', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('John', 'Doe', 'jdoe@corp.com', '2020-01-15', 1, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Jane', 'Smith', 'jsmith@corp.com', '2019-03-22', 2, 72000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Robert', 'Brown', 'rbrown@corp.com', '2021-06-10', 1, 95000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Emily', 'Davis', 'edavis@corp.com', '2018-11-05', 3, 60000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Michael', 'Wilson', 'mwilson@corp.com', '2022-02-20', 4, 110000);

INSERT INTO projects (project_name, description, start_date, department_id, priority_level) VALUES ('Alpha Deployment', 'Infrastructure migration', '2023-01-01', 1, 1);
INSERT INTO projects (project_name, description, start_date, department_id, priority_level) VALUES ('Global Branding', 'Rebranding campaign', '2023-03-15', 2, 2);
INSERT INTO projects (project_name, description, start_date, department_id, priority_level) VALUES ('Quarterly Audit', 'Financial review', '2023-04-01', 4, 3);
INSERT INTO projects (project_name, description, start_date, department_id, priority_level) VALUES ('Employee Survey', 'Annual satisfaction report', '2023-05-10', 3, 4);
INSERT INTO projects (project_name, description, start_date, department_id, priority_level) VALUES ('Process Optimization', 'Efficiency improvement', '2023-06-01', 5, 1);

INSERT INTO project_tasks (project_id, task_name, status, due_date, assigned_to) VALUES (1, 'Server Setup', 'In Progress', '2023-07-01', 1);
INSERT INTO project_tasks (project_id, task_name, status, due_date, assigned_to) VALUES (1, 'Load Balancer', 'Pending', '2023-07-15', 3);
INSERT INTO project_tasks (project_id, task_name, status, due_date, assigned_to) VALUES (2, 'Ad Campaign', 'Completed', '2023-08-01', 2);
INSERT INTO project_tasks (project_id, task_name, status, due_date, assigned_to) VALUES (3, 'Balance Sheet', 'In Progress', '2023-08-15', 5);
INSERT INTO project_tasks (project_id, task_name, status, due_date, assigned_to) VALUES (4, 'Survey Distribution', 'Pending', '2023-09-01', 4);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'Active';
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET status = 'Completed' WHERE id = 2;
UPDATE project_tasks SET priority = 'High' WHERE id = 1;
UPDATE project_tasks SET priority = 'Medium' WHERE id = 2;
UPDATE project_tasks SET priority = 'Low' WHERE id = 3;
UPDATE project_tasks SET priority = 'High' WHERE id = 4;
UPDATE project_tasks SET priority = 'Medium' WHERE id = 5;

UPDATE departments SET manager_id = 3 WHERE id = 1;
UPDATE departments SET manager_id = 2 WHERE id = 2;
UPDATE departments SET manager_id = 4 WHERE id = 3;
UPDATE departments SET manager_id = 5 WHERE id = 4;
UPDATE departments SET manager_id = 1 WHERE id = 5;