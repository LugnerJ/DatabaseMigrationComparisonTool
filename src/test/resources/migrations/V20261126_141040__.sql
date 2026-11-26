DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS audit_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(id),
    project_id INTEGER NOT NULL REFERENCES projects(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_performance (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(id),
    review_date DATE NOT NULL,
    rating INTEGER NOT NULL,
    comments TEXT,
    reviewer_name VARCHAR(255)
);

CREATE TABLE department_resources (
    id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    acquired_date DATE
);

CREATE TABLE system_logs (
    id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_resources TO application_user;
GRANT INSERT ON system_logs TO application_user;

GRANT SELECT ON departments TO audit_user;
GRANT SELECT ON employees TO audit_user;
GRANT SELECT ON projects TO audit_user;
GRANT SELECT ON project_assignments TO audit_user;
GRANT SELECT ON employee_performance TO audit_user;
GRANT SELECT ON department_resources TO audit_user;
GRANT SELECT ON system_logs TO audit_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-10', 92000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, '2019-06-22', 65000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Diana', 'Evans', 'diana@company.com', 3, '2022-09-05', 70000);

INSERT INTO projects (project_code, title, start_date, status) VALUES ('PRJ-001', 'Cloud Migration', '2023-01-01', 'In Progress');
INSERT INTO projects (project_code, title, start_date, status) VALUES ('PRJ-002', 'Data Warehouse', '2023-02-15', 'Planning');
INSERT INTO projects (project_code, title, start_date, status) VALUES ('PRJ-003', 'Security Audit', '2023-04-01', 'Completed');

INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 1, 'Senior Developer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (4, 3, 'Analyst');

INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_name) VALUES (1, '2023-12-01', 5, 'Exceptional performance', 'Manager A');
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_name) VALUES (2, '2023-12-01', 4, 'Strong contributions', 'Manager A');
INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_name) VALUES (3, '2023-12-01', 4, 'Reliable work', 'Manager B');

INSERT INTO department_resources (department_id, resource_name, quantity, acquired_date) VALUES (1, 'Laptop', 20, '2023-01-01');
INSERT INTO department_resources (department_id, resource_name, quantity, acquired_date) VALUES (1, 'Monitor', 40, '2023-01-05');
INSERT INTO department_resources (department_id, resource_name, quantity, acquired_date) VALUES (2, 'Printer', 2, '2022-05-10');

INSERT INTO system_logs (log_level, message, affected_table) VALUES ('INFO', 'Database initialization completed successfully', 'ALL');
INSERT INTO system_logs (log_level, message, affected_table) VALUES ('INFO', 'Users created and permissions granted', 'AUTH');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_performance ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN user_triggered VARCHAR(100);
ALTER TABLE departments ADD COLUMN site_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);