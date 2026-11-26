DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    performance_rating INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level SMALLINT,
    status VARCHAR(50)
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER,
    role_description TEXT
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(255),
    performed_by VARCHAR(100),
    timestamp_recorded TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100)
);

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 450000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 88000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'David', 'Wilson', 'david@company.com', 65000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Eve', 'Davis', 'eve@company.com', 92000);

INSERT INTO projects (department_id, title, status, priority_level) VALUES (1, 'Cloud Migration', 'In Progress', 1);
INSERT INTO projects (department_id, title, status, priority_level) VALUES (1, 'API Security', 'Planning', 2);
INSERT INTO projects (department_id, title, status, priority_level) VALUES (2, 'Summer Campaign', 'Active', 1);
INSERT INTO projects (department_id, title, status, priority_level) VALUES (3, 'Recruitment Drive', 'Active', 3);
INSERT INTO projects (department_id, title, status, priority_level) VALUES (4, 'Audit 2024', 'Finished', 1);

INSERT INTO task_assignments (employee_id, project_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO task_assignments (employee_id, project_id, hours_allocated) VALUES (1, 2, 20);
INSERT INTO task_assignments (employee_id, project_id, hours_allocated) VALUES (2, 1, 30);
INSERT INTO task_assignments (employee_id, project_id, hours_allocated) VALUES (3, 3, 50);
INSERT INTO task_assignments (employee_id, project_id, hours_allocated) VALUES (4, 4, 15);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(200);

INSERT INTO audit_logs (event_name, performed_by, affected_table) VALUES ('Database Migration', 'Admin', 'departments');
INSERT INTO audit_logs (event_name, performed_by, affected_table) VALUES ('Database Migration', 'Admin', 'employees');
INSERT INTO audit_logs (event_name, performed_by, affected_table) VALUES ('Database Migration', 'Admin', 'projects');
INSERT INTO audit_logs (event_name, performed_by, affected_table) VALUES ('Database Migration', 'Admin', 'task_assignments');
INSERT INTO audit_logs (event_name, performed_by, affected_table) VALUES ('User Provisioning', 'Admin', 'roles');

UPDATE employees SET salary = salary * 1.05 WHERE performance_rating > 4;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';
UPDATE task_assignments SET hours_allocated = hours_allocated + 5 WHERE role_description IS NULL;
UPDATE audit_logs SET event_name = 'Updated System Config' WHERE id = 1;

COMMIT;