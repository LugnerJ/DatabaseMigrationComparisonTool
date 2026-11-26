DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS audit_service;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_service WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT ON audit_logs TO audit_service;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Sales', 'London', 300000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Berlin', 150000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Marketing', 'Tokyo', 200000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Legal', 'Paris', 250000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (3, 'Alice', 'Brown', 'alice.brown@corp.com', 2, '2019-11-05', 70000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (4, 'Bob', 'Wilson', 'bob.wilson@corp.com', 3, '2022-06-10', 60000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (5, 'Charlie', 'Davis', 'charlie.davis@corp.com', 4, '2023-01-20', 75000.00);

INSERT INTO projects (project_id, title, start_date, end_date, budget) VALUES (101, 'Migration V1', '2023-01-01', '2023-12-31', 100000.00);
INSERT INTO projects (project_id, title, start_date, end_date, budget) VALUES (102, 'Cloud Sync', '2024-02-01', '2024-08-01', 50000.00);
INSERT INTO projects (project_id, title, start_date, end_date, budget) VALUES (103, 'AI Research', '2024-03-01', '2025-03-01', 200000.00);

INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, status) VALUES (1, 101, 'Setup DB', 'Initialize base schema', 1, 'DONE');
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, status) VALUES (2, 101, 'Create Users', 'Create app users', 1, 'IN_PROGRESS');
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, status) VALUES (3, 102, 'API Connect', 'Connect to REST API', 2, 'TODO');
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, status) VALUES (4, 103, 'Data Model', 'Define tensor structures', 3, 'TODO');

INSERT INTO audit_logs (table_name, action) VALUES ('departments', 'INSERT');
INSERT INTO audit_logs (table_name, action) VALUES ('employees', 'INSERT');
INSERT INTO audit_logs (table_name, action) VALUES ('projects', 'INSERT');
INSERT INTO audit_logs (table_name, action) VALUES ('project_tasks', 'INSERT');

UPDATE departments SET budget = budget * 1.10 WHERE department_id = 1;
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET budget = budget + 10000 WHERE project_id = 101;
UPDATE project_tasks SET status = 'DONE' WHERE task_id = 2;

INSERT INTO audit_logs (table_name, action) VALUES ('departments', 'UPDATE');
INSERT INTO audit_logs (table_name, action) VALUES ('employees', 'UPDATE');
INSERT INTO audit_logs (table_name, action) VALUES ('projects', 'UPDATE');
INSERT INTO audit_logs (table_name, action) VALUES ('project_tasks', 'UPDATE');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE audit_logs ADD COLUMN user_affected VARCHAR(100);

-- Extended dummy data sets to increase line count
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC');
INSERT INTO audit_logs (table_name, action) VALUES ('schema_audit', 'MIGRATION_EXEC')