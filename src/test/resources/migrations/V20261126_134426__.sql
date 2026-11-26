DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS auditor_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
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
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(50),
    entity_id INTEGER,
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_members TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;
GRANT SELECT ON audit_logs TO auditor_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'London', 1200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Tokyo', 3500000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2019-03-22', 82000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) 
VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 1, '2021-06-10', 105000);

INSERT INTO projects (project_name, description, start_date, manager_id) 
VALUES ('Cloud Migration', 'Moving internal servers to AWS', '2023-01-01', 1);
INSERT INTO projects (project_name, description, start_date, manager_id) 
VALUES ('HR Portal Update', 'Refreshing internal UI', '2023-02-15', 2);

INSERT INTO project_tasks (project_id, title, priority, deadline) 
VALUES (1, 'Setup VPC', 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks (project_id, title, priority, deadline) 
VALUES (1, 'Migrate DB', 2, '2023-03-01 17:00:00');
INSERT INTO project_tasks (project_id, title, priority, deadline) 
VALUES (2, 'Update Payroll UI', 1, '2023-04-01 12:00:00');

INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by) VALUES ('CREATE', 'departments', 1, 'admin');
INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by) VALUES ('CREATE', 'employees', 1, 'admin');
INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by) VALUES ('CREATE', 'projects', 1, 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(employee_id);
ALTER TABLE audit_logs ADD COLUMN metadata TEXT;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;

UPDATE projects SET status = 'IN_PROGRESS' WHERE project_id = 1;
UPDATE projects SET status = 'PLANNED' WHERE project_id = 2;

UPDATE departments SET manager_name = 'Robert Brown' WHERE department_id = 1;
UPDATE departments SET manager_name = 'Sarah White' WHERE department_id = 2;
UPDATE departments SET manager_name = 'Ken Tanaka' WHERE department_id = 3;

UPDATE project_tasks SET assigned_to = 3 WHERE task_id = 1;
UPDATE project_tasks SET assigned_to = 1 WHERE task_id = 2;
UPDATE project_tasks SET assigned_to = 2 WHERE task_id = 3;

UPDATE audit_logs SET metadata = 'Initial data load' WHERE log_id IN (1, 2, 3)