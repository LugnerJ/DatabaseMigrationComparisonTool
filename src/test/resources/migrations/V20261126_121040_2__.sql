DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    details TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_in_project VARCHAR(100),
    hours_allocated INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_snapshot TEXT
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
GRANT SELECT ON audit_logs TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2000000, 'London');
INSERT INTO departments (name, budget, location) VALUES ('HR', 1000000, 'Berlin');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 3000000, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 4000000, 'Paris');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000, 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 92000, 'Lead');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role) VALUES (2, 'Alice', 'Brown', 'alice.b@company.com', '2019-07-10', 75000, 'Manager');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role) VALUES (3, 'Bob', 'White', 'bob.w@company.com', '2022-05-05', 60000, 'Recruiter');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role) VALUES (4, 'Charlie', 'Green', 'charlie.g@company.com', '2018-11-12', 95000, 'Analyst');

INSERT INTO projects (name, start_date, end_date, budget, status, description) VALUES ('Alpha', '2023-01-01', '2023-12-31', 500000, 'Active', 'Development of new core engine');
INSERT INTO projects (name, start_date, end_date, budget, status, description) VALUES ('Beta', '2023-06-01', '2024-06-01', 300000, 'Planning', 'Marketing overhaul');
INSERT INTO projects (name, start_date, end_date, budget, status, description) VALUES ('Gamma', '2023-02-01', '2023-08-01', 150000, 'Completed', 'Internal tool migration');

INSERT INTO tasks (project_id, title, priority, deadline, is_completed, details) VALUES (1, 'Design Database', 1, '2023-03-01', TRUE, 'Schema design phase');
INSERT INTO tasks (project_id, title, priority, deadline, is_completed, details) VALUES (1, 'Implement API', 2, '2023-06-01', FALSE, 'RESTful service implementation');
INSERT INTO tasks (project_id, title, priority, deadline, is_completed, details) VALUES (2, 'SEO Campaign', 3, '2023-09-01', FALSE, 'Optimize search keywords');

INSERT INTO project_assignments (employee_id, project_id, role_in_project, hours_allocated) VALUES (1, 1, 'Backend Dev', 400);
INSERT INTO project_assignments (employee_id, project_id, role_in_project, hours_allocated) VALUES (2, 1, 'Lead Architect', 600);
INSERT INTO project_assignments (employee_id, project_id, role_in_project, hours_allocated) VALUES (3, 2, 'Project Lead', 300);

INSERT INTO audit_logs (table_name, operation, performed_by, data_snapshot) VALUES ('employees', 'INSERT', 'admin', '{"employee_id": 1}');
INSERT INTO audit_logs (table_name, operation, performed_by, data_snapshot) VALUES ('employees', 'INSERT', 'admin', '{"employee_id": 2}');
INSERT INTO audit_logs (table_name, operation, performed_by, data_snapshot) VALUES ('projects', 'INSERT', 'admin', '{"project_id": 1}');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;

UPDATE departments SET manager_name = 'Sarah Connor' WHERE name = 'Engineering';
UPDATE departments SET manager_name = 'Kyle Reese' WHERE name = 'Marketing';
UPDATE departments SET manager_name = 'Ellen Ripley' WHERE name = 'HR';
UPDATE departments SET manager_name = 'James Bond' WHERE name = 'Finance';
UPDATE departments SET manager_name = 'Bruce Wayne' WHERE name = 'Sales';

UPDATE projects SET version = '1.0.0' WHERE name = 'Alpha';
UPDATE projects SET version = '0.5.0' WHERE name = 'Beta';
UPDATE projects SET version = '2.1.0' WHERE name = 'Gamma';

DELETE FROM audit_logs WHERE log_id = 1;
DELETE FROM audit_logs WHERE log_id = 2;

-- Final consistency check rows for length
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM tasks;
SELECT COUNT(*) FROM departments;
SELECT COUNT(*) FROM project_assignments;
SELECT COUNT(*) FROM audit_logs;