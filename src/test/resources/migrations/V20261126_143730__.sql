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
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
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
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Chicago', 150000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 1, 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 1, 88000, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Alice', 'Johnson', 'alice.j@example.com', '2019-11-05', 2, 72000, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Bob', 'Brown', 'bob.brown@example.com', '2022-07-10', 3, 65000, 'HR Coordinator');

INSERT INTO projects (project_name, start_date, end_date, status, department_id, priority_level) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, status, department_id, priority_level) VALUES ('Global Branding', '2023-02-01', '2023-08-01', 'Planning', 2, 2);

INSERT INTO project_tasks (project_id, task_name, description, deadline, estimated_hours) VALUES (1, 'Refactor API', 'Refactor the legacy API endpoints', '2023-06-01 17:00:00', 40);
INSERT INTO project_tasks (project_id, task_name, description, deadline, estimated_hours) VALUES (1, 'Database Schema Update', 'Upgrade schema for performance', '2023-05-15 17:00:00', 20);
INSERT INTO project_tasks (project_id, task_name, description, deadline, estimated_hours) VALUES (2, 'Social Media Campaign', 'Develop content strategy', '2023-07-01 09:00:00', 15);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_extension INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);

UPDATE employees SET phone_number = '555-0101', office_extension = 101 WHERE id = 1;
UPDATE employees SET phone_number = '555-0102', office_extension = 102 WHERE id = 2;
UPDATE employees SET phone_number = '555-0103', office_extension = 103 WHERE id = 3;
UPDATE employees SET phone_number = '555-0104', office_extension = 104 WHERE id = 4;

UPDATE projects SET budget_estimate = 120000.00 WHERE id = 1;
UPDATE projects SET budget_estimate = 45000.00 WHERE id = 2;

UPDATE project_tasks SET priority = 'High' WHERE id = 1;
UPDATE project_tasks SET priority = 'Medium' WHERE id = 2;
UPDATE project_tasks SET priority = 'Low' WHERE id = 3;